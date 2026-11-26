#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from marvel device
$(call inherit-product, device/motorola/marvel/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_NAME := lineage_marvel
PRODUCT_DEVICE := marvel
PRODUCT_MANUFACTURER := motorola
PRODUCT_BRAND := motorola
PRODUCT_MODEL := motorola edge 70 fusion

PRODUCT_GMS_CLIENTID_BASE := android-motorola

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="marvel_ge-user 17 A171WEH.36-31 24fc3ca-70ed6 release-keys MW-543" \
    BuildFingerprint=motorola/marvel_ge/marvel:17/A171WEH.36-31/24fc3ca-70ed6:user/release-keys \
    DeviceProduct=marvel_ge
