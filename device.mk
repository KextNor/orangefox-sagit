#
# Copyright (C) 2020-2026 OrangeFox Recovery Project
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := device/xiaomi/sagit

# Shipping API (MI 6 launched with Android 7.1.1 / API 25)
PRODUCT_SHIPPING_API_LEVEL := 25

# Copy the device recovery ramdisk overlay (init.recovery.*.rc, ueventd.qcom.rc,
# keymaster/gatekeeper service blobs, vendor libs) into the recovery root.
# vendor/twrp/config/common.mk does NOT do this automatically; every
# fox_16.0 device tree must copy its own recovery/root/.
ifneq ($(wildcard $(LOCAL_PATH)/recovery/root/.),)
PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,$(LOCAL_PATH)/recovery/root/,$(TARGET_COPY_OUT_RECOVERY)/root/)
endif

# TWRP / OrangeFox build flags
# NOTE: TW_THEME must be in product-level mk, NOT BoardConfig.mk
TW_THEME := portrait_hdpi
TW_FRAMERATE := 60
TARGET_RECOVERY_PIXEL_FORMAT := RGBX_8888

# TWRP flags (product level)
RECOVERY_SDCARD_ON_DATA := true
BOARD_HAS_NO_REAL_SDCARD := true
TW_EXCLUDE_DEFAULT_USB_INIT := true
TW_EXTRA_LANGUAGES := true
TW_INPUT_BLACKLIST := "hbtp_vm"
TW_INCLUDE_NTFS_3G := true
TW_USE_TOOLBOX := true
TARGET_USES_LOGD := true
TWRP_INCLUDE_LOGCAT := true
# NOTE: TW_SCREEN_BLANK_ON_BOOT is intentionally NOT set here.
# It breaks the touch controller on sagit; BoardConfig.mk uses TW_NO_SCREEN_BLANK instead.

# Crypto / FBE
TW_USE_FSCRYPT_POLICY := 1
TW_INCLUDE_CRYPTO := true
TW_INCLUDE_CRYPTO_FBE := true

# A16 QCOM FBE decryption
# The QCOM twrp-common tree (device/qcom/twrp-common) provides the
# qcom_decrypt package and init.recovery.qcom_decrypt.rc, which starts
# qseecomd plus the matching keymaster/gatekeeper service at runtime.
PRODUCT_PACKAGES += \
    qcom_decrypt \
    android.system.keystore2

# sagit ships keymaster 3.0 (msm8998 / MIUI vendor blobs)
OF_DEFAULT_KEYMASTER_VERSION := 3.0
PRODUCT_PROPERTY_OVERRIDES += \
    ro.fox.keymaster_version=3

# Decryption libraries
TARGET_RECOVERY_DEVICE_MODULES += \
    libion \
    vendor.display.config@1.0 \
    vendor.display.config@2.0
RECOVERY_LIBRARY_SOURCE_FILES += \
    $(TARGET_OUT_SHARED_LIBRARIES)/libion.so

# Fastbootd
PRODUCT_PACKAGES += \
    fastbootd \
    android.hardware.fastboot@1.0-impl-mock \
    android.hardware.fastboot@1.0-impl-mock.recovery

# Exclude Apex
TW_EXCLUDE_APEX := true

# OEM otacert
PRODUCT_EXTRA_RECOVERY_KEYS += \
    vendor/recovery/security/miui

# Platform version / security patch (OrangeFox R12.x requirement)
PLATFORM_VERSION := 99.87.36
PLATFORM_VERSION_LAST_STABLE := $(PLATFORM_VERSION)
PLATFORM_SECURITY_PATCH := 2099-12-31
VENDOR_SECURITY_PATCH := $(PLATFORM_SECURITY_PATCH)

# Misc
TARGET_USES_MKE2FS := true
TARGET_RECOVERY_QCOM_RTC_FIX := true
TW_SUPPORT_INPUT_AIDL_HAPTICS := true
