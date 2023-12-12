From: "Fiona Zhao" <fiona.zyue@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/48] Fix trailing whitespace
Date: Tue, 12 Dec 2023 04:43:00 +0000
Message-ID: <273710.patch.c238ff1fff06@nixpkgs.nixlore.dev>
In-Reply-To: <273710@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710/commits/c238ff1fff067ddb858d35eb4e171a98ba2e029f
X-GitHub-Login: moonshxne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-ghc-9.8.x.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index 8e7ecf8691e6..385ed54773f7 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -81,11 +81,11 @@ self: super: {
   th-abstraction = super.th-abstraction_0_6_0_0;
 
   cabal-fmt =
-    if pkgs.stdenv.targetPlatform.isDarwin && pkgs.stdenv.targetPlatform.isAarch64 then 
+    if pkgs.stdenv.targetPlatform.isDarwin && pkgs.stdenv.targetPlatform.isAarch64 then
       overrideCabal (drv: {
         enableSeparateBinOutput = false;
       }) (super.cabal-fmt)
-    else 
+    else
       super.cabal-fmt;
 
   ChasingBottoms = dontCheck (doJailbreak super.ChasingBottoms); # base >=4.2 && <4.19
@@ -118,7 +118,7 @@ self: super: {
   # https://haskell-language-server.readthedocs.io/en/latest/support/plugin-support.html
   # lmao
   haskell-language-server = overrideCabal (drv: {
-    configureFlags = ([ 
+    configureFlags = ([
       "-f-class"
       "-f-rename"
       "-f-retrie"
