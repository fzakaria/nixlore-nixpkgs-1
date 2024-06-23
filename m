From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] haskellPackages: Fix whitespace
Date: Sun, 23 Jun 2024 11:48:23 +0000
Message-ID: <321948.patch.b9e4759dcda0@nixpkgs.nixlore.dev>
In-Reply-To: <321948@nixpkgs.nixlore.dev>
References: <321948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321948/commits/b9e4759dcda0e7245f145c590ccae31a0ac4e792
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 9f973b6902cc..f20f9cba34b6 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -250,7 +250,7 @@ self: super: {
   # Patch is needed to add support for time 1.10, which is only used in the tests
   # https://github.com/vincenthz/hs-hourglass/pull/56
   # Jailbreak is needed because a hackage revision added the (correct) time <1.10 bound.
-  hourglass = doJailbreak 
+  hourglass = doJailbreak
     (appendPatches [
       (pkgs.fetchpatch {
         name = "hourglass-pr-56.patch";
