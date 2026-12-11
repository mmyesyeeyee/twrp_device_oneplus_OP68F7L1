#
# OrangeFox Recovery Project build configuration for OnePlus Turbo 6X (PYS110 / OP68F7L1 - MT6878)
#
FDEVICE="OP68F7L1"

fox_get_target_device() {
    local chkdev=$(echo "$BASH_SOURCE" | grep -w "$FDEVICE")
    if [ -n "$chkdev" ]; then
        FOX_BUILD_DEVICE="$FDEVICE"
    else
        chkdev=$(set | grep BASH_ARGV | grep -w "$FDEVICE")
        [ -n "$chkdev" ] && FOX_BUILD_DEVICE="$FDEVICE"
    fi
}

if [ -z "$1" -a -z "$FOX_BUILD_DEVICE" ]; then
    fox_get_target_device
fi

if [ "$1" = "$FDEVICE" -o "$FOX_BUILD_DEVICE" = "$FDEVICE" ]; then
    export FOX_VENDOR_BOOT_RECOVERY=1
    export FOX_AB_DEVICE=1
    export FOX_VIRTUAL_AB_DEVICE=1
    export FOX_VANILLA_BUILD=1
    export FOX_RECOVERY_VENDOR_BOOT_PARTITION="/dev/block/by-name/vendor_boot"

    export FOX_TARGET_DEVICES="OP68F7L1,PYS110"
    export TARGET_DEVICE_ALT="PYS110"
    export FOX_BUILD_TYPE="Unofficial"
    export OF_MAINTAINER="Antigravity"

    export FOX_USE_BASH_SHELL=1
    export FOX_BUILD_BASH=1
    export FOX_ASH_IS_BASH=1
    export FOX_USE_TAR_BINARY=1
    export FOX_USE_SED_BINARY=1
    export FOX_USE_LZ4_BINARY=1
    export FOX_ENABLE_APP_MANAGER=1
    export FOX_ENABLE_KERNELSU_SUPPORT=1

    export OF_SCREEN_H=2400
    export OF_STATUS_H=100
    export OF_STATUS_INDENT_LEFT=48
    export OF_STATUS_INDENT_RIGHT=48
    export OF_CLOCK_POS=1
    export OF_ALLOW_DISABLE_NAVBAR=0

    export OF_USE_LZ4_COMPRESSION=1
    export OF_ENABLE_LPTOOLS=1
    export OF_ENABLE_FS_COMPRESSION=1
    export OF_WIPE_METADATA_AFTER_DATAFORMAT=1
    export OF_DEFAULT_TIMEZONE="CST-8"
fi
