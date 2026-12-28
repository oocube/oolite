#
# bump version to ${VER_FULL}
#

if [ -z "$VER_FULL" ]
then
    echo VER_FULL is not set. Not bumping any version.
    exit 0
fi

OLD_VERSION=1.93

bump_version() {
    echo Bumping version $VER_FULL into ${1}... >&2

    # Detect BSD version GNU
    if sed --version >/dev/null 2>&1
    then
        # GNU sed (Linux, Git Bash, WSL)
        sed -i "s/${OLD_VERSION}/${VER_FULL}/" $1
    else
        # BSD sed (MacOS)
       sed -i '' "s/${OLD_VERSION}/${VER_FULL}/" $1
    fi
}

bump_version Resources/InfoPlist.strings
