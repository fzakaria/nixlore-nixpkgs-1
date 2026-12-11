From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] maven: 3.10.1 -> 3.10.2
Date: Fri, 11 Dec 2026 17:50:15 +0000
Message-ID: <600934.patch.e33566629c7a@nixpkgs.nixlore.dev>
In-Reply-To: <600934@nixpkgs.nixlore.dev>
References: <600934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600934/commits/e33566629c7af1b7260f4a45e801be21782c5b20
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 75c82a18ac80fbf483e052f9d1fbc0c63d3971e2)
---
 pkgs/by-name/ma/maven/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maven/package.nix b/pkgs/by-name/ma/maven/package.nix
index 082ed1c4db12..2c81a0eca705 100644
--- a/pkgs/by-name/ma/maven/package.nix
+++ b/pkgs/by-name/ma/maven/package.nix
@@ -10,11 +10,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "maven";
-  version = "3.10.1";
+  version = "3.10.2";
 
   src = fetchurl {
     url = "mirror://apache/maven/maven-3/${finalAttrs.version}/binaries/apache-maven-${finalAttrs.version}-bin.tar.gz";
-    hash = "sha256-gQuDSPCkD5EWwgIJP64Afr6r9naZvzTYHuficiieCFo=";
+    hash = "sha256-i6ExIXlCQ+YE28pQQ59q5knOYCZ1oWcSlVb9UClHskk=";
   };
 
   sourceRoot = ".";
