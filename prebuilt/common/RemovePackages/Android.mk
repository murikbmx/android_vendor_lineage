LOCAL_PATH := $(call my-dir)

# Keeps unwanted apps out of the image no matter which product makefile
# (AOSP, Lineage or device vendor) adds them.
include $(CLEAR_VARS)
LOCAL_MODULE := RemovePackages
LOCAL_MODULE_CLASS := APPS
LOCAL_MODULE_TAGS := optional
LOCAL_OVERRIDES_PACKAGES := \
    AppDirectedSMSService \
    BookmarkProvider \
    CalendarProvider \
    Camelot \
    CarrierWifi \
    Etar \
    Glimpse \
    Jelly \
    LiveWallpapersPicker \
    MusicFX \
    Stk \
    Tag \
    Twelve
LOCAL_UNINSTALLABLE_MODULE := true
LOCAL_CERTIFICATE := PRESIGNED
LOCAL_SRC_FILES := /dev/null
include $(BUILD_PREBUILT)
