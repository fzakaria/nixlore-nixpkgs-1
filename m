From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maven: 3.10.2 -> 3.10.3
Date: Thu, 10 Dec 2026 15:34:08 +0000
Message-ID: <600379.patch.3b65a4ad3033@nixpkgs.nixlore.dev>
In-Reply-To: <600379@nixpkgs.nixlore.dev>
References: <600379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600379/commits/3b65a4ad30334a3c47b9e43d43120ada856977a5
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210153408.f0U3lmzQWVEQwGbanalU0KR8po1PD-1br2m37kKVYoc@z>

---
 pkgs/by-name/ma/maven/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maven/package.nix b/pkgs/by-name/ma/maven/package.nix
index 2c81a0eca705..3bea4d94154c 100644
--- a/pkgs/by-name/ma/maven/package.nix
+++ b/pkgs/by-name/ma/maven/package.nix
@@ -10,11 +10,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "maven";
-  version = "3.10.2";
+  version = "3.10.3";
 
   src = fetchurl {
     url = "mirror://apache/maven/maven-3/${finalAttrs.version}/binaries/apache-maven-${finalAttrs.version}-bin.tar.gz";
-    hash = "sha256-i6ExIXlCQ+YE28pQQ59q5knOYCZ1oWcSlVb9UClHskk=";
+    hash = "sha256-sXAOGzhsN68xuER0nDO0eLcHRkava9fzme7eR1OBdqE=";
   };
 
   sourceRoot = ".";
