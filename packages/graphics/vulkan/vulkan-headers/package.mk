# SPDX-License-Identifier: GPL-2.0-only
# Copyright (C) 2018-present Frank Hartung (supervisedthinking (@) gmail.com)
# Copyright (C) 2021-present Team LibreELEC (https://libreelec.tv)

PKG_NAME="vulkan-headers"
PKG_VERSION="1.4.371"
PKG_SHA256="8f420e53af977e012041f73eb30015bdde48445bfa5661a640ba2e977d091c20"
PKG_LICENSE="Apache-2.0 OR MIT"
PKG_SITE="https://github.com/KhronosGroup/Vulkan-Headers"
PKG_URL="https://github.com/KhronosGroup/Vulkan-Headers/archive/v${PKG_VERSION}.tar.gz"
PKG_DEPENDS_HOST="toolchain:host"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="Vulkan Header files and API registry"

# The API registry (vk.xml and friends, 19 MB) is for code generators at
# build time, which read it from the sysroot. The image has no use for it.
post_makeinstall_target() {
  rm -rf ${INSTALL}/usr/share/vulkan/registry
}
