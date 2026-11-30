TARGET := iphone:clang:latest:15.0
ARCHS = arm64 arm64e
THEOS_PACKAGE_SCHEME = rootless
INSTALL_TARGET_PROCESSES = SpringBoard

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = CC12

CC12_FILES = Tweak.x
CC12_CFLAGS = -fobjc-arc
CC12_FRAMEWORKS = UIKit QuartzCore AVFoundation

include $(THEOS_MAKE_PATH)/tweak.mk
