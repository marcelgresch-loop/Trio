#!/bin/sh
set -e
cat > "$CI_PRIMARY_REPOSITORY_PATH/ConfigOverride.xcconfig" <<EOF
DEVELOPER_TEAM = F84SBG2V78
BUNDLE_IDENTIFIER = org.nightscout.F84SBG2V78.trio.marcel
TRIO_APP_GROUP_ID = group.org.nightscout.F84SBG2V78.trio.marcel.trio-app-group
APP_BUILD_NUMBER = $((100 + CI_BUILD_NUMBER))
EOF
