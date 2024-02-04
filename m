From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] haskellPackages.tasty-discover: allow hspec 2.11.*
Date: Sun, 04 Feb 2024 15:02:10 +0000
Message-ID: <286305.patch.3f51344505eb@nixpkgs.nixlore.dev>
In-Reply-To: <286305@nixpkgs.nixlore.dev>
References: <286305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286305/commits/3f51344505eb7336eaf4bc49c539c5bd5b8842e3
X-GitHub-Login: danielrolls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7603ceb4f717..2869818bf328 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -208,6 +208,7 @@ self: super: {
 
   # Too strict bounds on hspec < 2.11
   http-api-data = doJailbreak super.http-api-data;
+  tasty-discover = doJailbreak super.tasty-discover;
 
   # Allow aeson == 2.1.*
   # https://github.com/hdgarrood/aeson-better-errors/issues/23
