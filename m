From: "misilelaboratory" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harfbuzz: 10.2.0 -> 11.0.1
Date: Fri, 21 Feb 2025 18:33:32 +0000
Message-ID: <384004.patch.6047530a62f5@nixpkgs.nixlore.dev>
In-Reply-To: <384004@nixpkgs.nixlore.dev>
References: <384004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384004/commits/6047530a62f59b70f7c85bef1ef08be7f16c6718
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/harfbuzz/harfbuzz/releases/tag/10.3.0
https://github.com/harfbuzz/harfbuzz/releases/tag/10.4.0
https://github.com/harfbuzz/harfbuzz/releases/tag/11.0.0
https://github.com/harfbuzz/harfbuzz/releases/tag/11.0.1

Signed-off-by: misilelaboratory <misileminecord@gmail.com>
---
 pkgs/development/libraries/harfbuzz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
index 243ebdae7351..025282f4f039 100644
--- a/pkgs/development/libraries/harfbuzz/default.nix
+++ b/pkgs/development/libraries/harfbuzz/default.nix
@@ -36,11 +36,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "harfbuzz${lib.optionalString withIcu "-icu"}";
-  version = "10.2.0";
+  version = "11.0.1";
 
   src = fetchurl {
     url = "https://github.com/harfbuzz/harfbuzz/releases/download/${finalAttrs.version}/harfbuzz-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Yg40aPrsLqhoXTLEalhGm4UO9jBAs1Zc3gWVmCW0gic=";
+    hash = "sha256-SniQCQU4E222R0IHOvS013ari1DmhVZ2qBZeuLf2C3o=";
   };
 
   postPatch =
