From: "Simon Hauser" <simon.hauser@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] ghostscript: 10.04.0 -> 10.05.0
Date: Sun, 23 Mar 2025 17:59:48 +0000
Message-ID: <392466.patch.e168cc8e97c7@nixpkgs.nixlore.dev>
In-Reply-To: <392466@nixpkgs.nixlore.dev>
References: <392466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392466/commits/e168cc8e97c7ea9fa6468a54059b159da49499de
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ArtifexSoftware/ghostpdl-downloads/releases/tag/gs10050
(cherry picked from commit 9bb374e093df8045b7c4b8f98eb6b1a78f46cef1)
---
 pkgs/by-name/gh/ghostscript/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/ghostscript/package.nix b/pkgs/by-name/gh/ghostscript/package.nix
index c9557858a161..c74e5882d9bf 100644
--- a/pkgs/by-name/gh/ghostscript/package.nix
+++ b/pkgs/by-name/gh/ghostscript/package.nix
@@ -62,11 +62,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "ghostscript${lib.optionalString x11Support "-with-X"}";
-  version = "10.04.0";
+  version = "10.05.0";
 
   src = fetchurl {
     url = "https://github.com/ArtifexSoftware/ghostpdl-downloads/releases/download/gs${lib.replaceStrings ["."] [""] version}/ghostscript-${version}.tar.xz";
-    hash = "sha256-Un7vC2zQTs8cjXoReWxppS00/+Nq/KhqQAcpovwByIc=";
+    hash = "sha256-qsnE/fYYBadvYiABJzXBroMoE3iDFL/AQFXMDIlZuaM=";
   };
 
   patches = [
