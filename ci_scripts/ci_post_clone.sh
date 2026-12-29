#!/bin/sh
set -e

# Merged from nightscout/Trio PR #1914 (Xcode Cloud preparation) with
# Marcel's separate identifiers kept explicitly as a safeguard.
# Config.xcconfig in this fork already carries the same identifiers;
# writing them to ConfigOverride.xcconfig here makes the Xcode Cloud
# build independent of the ##TEAM_ID## placeholder in Config.xcconfig.

echo "Xcode Cloud post-clone: preparing Trio for team F84SBG2V78"

cd "$CI_PRIMARY_REPOSITORY_PATH"

# Xcode Cloud may check out the commit without its branch. The app reads its
# branch from git, so a detached checkout would show "detached". Put the
# branch back.
if [ -n "$CI_BRANCH" ]; then
  git checkout -B "$CI_BRANCH"
  echo "Xcode Cloud: on branch $CI_BRANCH"
fi

# Initialize git submodules (Xcode Cloud does not do this automatically)
git submodule sync --recursive
git submodule update --init --recursive

# Apply submodule patches, if any are present
if ls ./patches/*.patch > /dev/null 2>&1; then
  git apply ./patches/*.patch --allow-empty -v --whitespace=fix
fi

# Keep the existing build-number offset for this fork.
BUILD_NUMBER=$((100 + ${CI_BUILD_NUMBER:-0}))

cat > "$CI_PRIMARY_REPOSITORY_PATH/ConfigOverride.xcconfig" <<EOF
DEVELOPER_TEAM = F84SBG2V78
DEVELOPMENT_TEAM = F84SBG2V78
BUNDLE_IDENTIFIER = org.nightscout.F84SBG2V78.trio.marcel
TRIO_APP_GROUP_ID = group.org.nightscout.F84SBG2V78.trio.marcel.trio-app-group
APP_BUILD_NUMBER = $BUILD_NUMBER
EOF

echo "ConfigOverride.xcconfig written:"
cat "$CI_PRIMARY_REPOSITORY_PATH/ConfigOverride.xcconfig"
