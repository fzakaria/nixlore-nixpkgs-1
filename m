From: "quinneden" <quinnyxboy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] betterdisplaycli: refactor
Date: Fri, 13 Dec 2024 05:44:42 +0000
Message-ID: <364804.patch.0744bc190c01@nixpkgs.nixlore.dev>
In-Reply-To: <364804@nixpkgs.nixlore.dev>
References: <364804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364804/commits/0744bc190c0167c203f3483f750536288e4bad6d
X-GitHub-Login: quinneden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/betterdisplaycli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/betterdisplaycli/package.nix b/pkgs/by-name/be/betterdisplaycli/package.nix
index 74ce4fe27d0f..0ca56b2f3fe0 100644
--- a/pkgs/by-name/be/betterdisplaycli/package.nix
+++ b/pkgs/by-name/be/betterdisplaycli/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "waydabber";
     repo = "betterdisplaycli";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-rfJDoPzIsBaKkGhgsGciErAoDycMDojxjYnT+oQZjnA=";
   };
 
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/waydabber/betterdisplaycli";
     license = lib.licenses.mit;
     mainProgram = "betterdisplaycli";
-    maintainers = [ ];
-    platforms = [ "aarch64-darwin" ];
+    maintainers = [ lib.maintainers.quinneden ];
+    platforms = [ "darwin" ];
   };
 })
