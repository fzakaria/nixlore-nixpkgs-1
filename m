From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] hicolor-icon-theme: format with rfc formater
Date: Wed, 22 May 2024 16:19:37 +0000
Message-ID: <313716.patch.9db19e0cffb6@nixpkgs.nixlore.dev>
In-Reply-To: <313716@nixpkgs.nixlore.dev>
References: <313716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313716/commits/9db19e0cffb604c216fa9ba6a3d1e5510a90278e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/hicolor-icon-theme/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/icons/hicolor-icon-theme/default.nix b/pkgs/data/icons/hicolor-icon-theme/default.nix
index 12275c7b1623..d5a4c49ee8d5 100644
--- a/pkgs/data/icons/hicolor-icon-theme/default.nix
+++ b/pkgs/data/icons/hicolor-icon-theme/default.nix
@@ -1,4 +1,11 @@
-{ lib, stdenvNoCC, fetchurl, meson, pkg-config, ninja }:
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  meson,
+  pkg-config,
+  ninja,
+}:
 
 stdenvNoCC.mkDerivation rec {
   pname = "hicolor-icon-theme";
