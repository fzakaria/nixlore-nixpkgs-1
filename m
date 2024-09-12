From: "casaca24" <jmacasac@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] got: 0.102 -> 0.103
Date: Thu, 12 Sep 2024 07:18:00 +0000
Message-ID: <341327.patch.ee0753f98685@nixpkgs.nixlore.dev>
In-Reply-To: <341327@nixpkgs.nixlore.dev>
References: <341327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341327/commits/ee0753f986855808d69bda58452c335599eff6a9
X-GitHub-Login: casaca24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/got/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/got/package.nix b/pkgs/by-name/go/got/package.nix
index 942e758972ff..29931498ccaf 100644
--- a/pkgs/by-name/go/got/package.nix
+++ b/pkgs/by-name/go/got/package.nix
@@ -27,11 +27,11 @@ let
 in
 stdenv'.mkDerivation (finalAttrs: {
   pname = "got";
-  version = "0.102";
+  version = "0.103";
 
   src = fetchurl {
     url = "https://gameoftrees.org/releases/portable/got-portable-${finalAttrs.version}.tar.gz";
-    hash = "sha256-qstQ6mZLCdYL5uQauMt7nGlEdPkPneGfu36RbaboN3c=";
+    hash = "sha256-MkBek/NTpU+rylSS5abFQl8Vm3phRFCQkpnI3INJKHg=";
   };
 
   nativeBuildInputs = [ pkg-config bison ]
