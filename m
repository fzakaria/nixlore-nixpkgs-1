From: "LeaderbotX400" <34589843+LeaderbotX400@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bump `globalprotect-openconnect` to `2.3.9`
Date: Fri, 13 Dec 2024 23:33:21 +0000
Message-ID: <365052.patch.859721a01cbe@nixpkgs.nixlore.dev>
In-Reply-To: <365052@nixpkgs.nixlore.dev>
References: <365052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365052/commits/859721a01cbec456cbb8aa3c359d1288913b11dd
X-GitHub-Login: LeaderbotX400
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/globalprotect-openconnect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/globalprotect-openconnect/default.nix b/pkgs/tools/networking/globalprotect-openconnect/default.nix
index a80f06768022..2e6014b72b3e 100644
--- a/pkgs/tools/networking/globalprotect-openconnect/default.nix
+++ b/pkgs/tools/networking/globalprotect-openconnect/default.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation rec {
   pname = "globalprotect-openconnect";
-  version = "1.4.9";
+  version = "2.3.9";
 
   src = fetchurl {
     url = "https://github.com/yuezk/GlobalProtect-openconnect/releases/download/v${version}/globalprotect-openconnect-${version}.tar.gz";
-    hash = "sha256-vhvVKESLbqHx3XumxbIWOXIreDkW3yONDMXMHxhjsvk=";
+    hash = "sha256-dKRDeNYPDVMA4hHxCuoc+87ns3iJSWm6neBfdn58/zw=";
   };
 
   nativeBuildInputs = [
