From: "Beisenherz, Steffen [CBC]" <steffen.beisenherz@rtl.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdoctor: 1.0.1 -> 1.1.0
Date: Tue, 07 Nov 2023 08:13:57 +0000
Message-ID: <266018.patch.c96253843b89@nixpkgs.nixlore.dev>
In-Reply-To: <266018@nixpkgs.nixlore.dev>
References: <266018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266018/commits/c96253843b89e6c14317c9234071d704a9c23c00
X-GitHub-Login: beisenherz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/kdoctor/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/kdoctor/default.nix b/pkgs/development/tools/kdoctor/default.nix
index 9ef755afbcaf..6c6969482609 100644
--- a/pkgs/development/tools/kdoctor/default.nix
+++ b/pkgs/development/tools/kdoctor/default.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kdoctor";
-  version = "1.0.1";
+  version = "1.1.0";
 
   src = fetchurl {
-    url = "https://github.com/Kotlin/${finalAttrs.pname}/releases/download/v${finalAttrs.version}/kdoctor_${finalAttrs.version}+92.zip";
-    hash = "sha256-rGK5U1JeXID9OcT8uzO3oO6f9MZgrW69LUHbEtj0SSQ=";
+    url = "https://github.com/Kotlin/${finalAttrs.pname}/releases/download/v${finalAttrs.version}/kdoctor_${finalAttrs.version}+97.zip";
+    hash = "sha256-H4lpdMf1AIU8BC+6DlvcwM1wLuEl+Hd9xBli/TGFMV4=";
   };
 
   nativeBuildInputs = [ unzip ];
