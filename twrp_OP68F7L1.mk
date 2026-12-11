#
# Copyright (C) 2026 The Android Open Source Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Installs gsi keys into ramdisk, to boot a developer GSI with verified boot.
$(call inherit-product, $(SRC_TARGET_DIR)/product/developer_gsi_keys.mk)

# Inherit from device makefile.
$(call inherit-product, device/oneplus/OP68F7L1/device.mk)

# Inherit some common TWRP stuff.
$(call inherit-product, vendor/twrp/config/common.mk)

TARGET_BOOT_ANIMATION_RES := 1080

PRODUCT_NAME := twrp_OP68F7L1
PRODUCT_DEVICE := OP68F7L1
PRODUCT_MANUFACTURER := OnePlus
PRODUCT_BRAND := OnePlus
PRODUCT_MODEL := PYS110

PRODUCT_GMS_CLIENTID_BASE := android-oneplus

# Mark vendor_boot recovery layout
PRODUCT_PROPERTY_OVERRIDES += \
    ro.twrp.vendor_boot=true

TW_DEVICE_VERSION := PYS110_A16_v1.0

PRODUCT_BUILD_PROP_OVERRIDES += \
    DeviceName=OP68F7L1 \
    BuildDesc="PYS110-user 16 UKQ1.231108.001 B.534e6a7-2c332ae-2dd56b9 release-keys" \
    BuildFingerprint=OnePlus/PYS110/OP68F7L1:16/UKQ1.231108.001/B.534e6a7-2c332ae-2dd56b9:user/release-keys
