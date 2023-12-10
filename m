From: "Lenny0939" <145877461+Lenny0939@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update libdrm from 2.4.117 to 2.4.118
Date: Sun, 10 Dec 2023 19:57:20 +0000
Message-ID: <273402.patch.0631995d9006@nixpkgs.nixlore.dev>
In-Reply-To: <273402@nixpkgs.nixlore.dev>
References: <273402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273402/commits/0631995d90064cc18002dd478a518faaf37ff488
X-GitHub-Login: Lenchog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hyprland requires version 2.4.118 as a dependency
---
 pkgs/development/libraries/libdrm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libdrm/default.nix b/pkgs/development/libraries/libdrm/default.nix
index 63a8522bd073..429fdc6d4a33 100644
--- a/pkgs/development/libraries/libdrm/default.nix
+++ b/pkgs/development/libraries/libdrm/default.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libdrm";
-  version = "2.4.117";
+  version = "2.4.118";
 
   src = fetchurl {
     url = "https://dri.freedesktop.org/${pname}/${pname}-${version}.tar.xz";
