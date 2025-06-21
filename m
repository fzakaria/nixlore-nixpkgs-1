From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libogg: 1.3.5 -> 1.3.6
Date: Sat, 21 Jun 2025 05:23:22 +0000
Message-ID: <418630.patch.624cb0a24830@nixpkgs.nixlore.dev>
In-Reply-To: <418630@nixpkgs.nixlore.dev>
References: <418630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418630/commits/624cb0a248309813a7e170e89768e2199d2018b5
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/xiph/ogg/releases/tag/v1.3.6
---
 pkgs/by-name/li/libogg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libogg/package.nix b/pkgs/by-name/li/libogg/package.nix
index 14ad2231d3bf..bdd0ba621967 100644
--- a/pkgs/by-name/li/libogg/package.nix
+++ b/pkgs/by-name/li/libogg/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libogg";
-  version = "1.3.5";
+  version = "1.3.6";
 
   src = fetchurl {
     url = "http://downloads.xiph.org/releases/ogg/libogg-${finalAttrs.version}.tar.xz";
-    sha256 = "01b7050bghdvbxvw0gzv588fn4a27zh42ljpwzm4vrf8dziipnf4";
+    hash = "sha256-XIJTQo4YGEDNINQfPKFlV6nMBLrUo9BMzoSAhnf6EGE=";
   };
 
   outputs = [
