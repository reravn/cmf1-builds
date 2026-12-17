# ========================================
# Copyright & Licensing
# ========================================
# Copyright (C) 2025-2026 The TeamWin Recovery Project
# SPDX-License-Identifier: Apache-2.0
#
# TWRP Device Config for MT6878
# Maintainer: LazymeaoProjects
# Date: 2026-08-XX
#

LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),mt6878)
    # Include all subdirectory makefiles under this directory
    include $(call all-subdir-makefiles,$(LOCAL_PATH))
endif

# Modify default recovery properties for debugging or custom boot setup
BOARD_RECOVERY_IMAGE_PREPARE += \
    # Disable ADB secure (useful for debugging or custom recovery behaviors)
    sed -i 's/ro.adb.secure=.*/ro.adb.secure=0/' $(TARGET_RECOVERY_ROOT_OUT)/prop.default; \
