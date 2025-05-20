From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.nix-tree: 0.6.1 -> 0.6.3
Date: Tue, 20 May 2025 16:24:21 +0000
Message-ID: <409117.patch.b054fdecb6db@nixpkgs.nixlore.dev>
In-Reply-To: <409117@nixpkgs.nixlore.dev>
References: <409117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409117/commits/b054fdecb6db1aac2fca6e17086e30783338bfab
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/hackage-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 32a135ebd8bf..0e5c61d17c3b 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -477173,8 +477173,8 @@ self: {
     }:
     mkDerivation {
       pname = "nix-tree";
-      version = "0.6.1";
-      sha256 = "1bnfdymkqpjr19c64my9zzmiggh7jy1fhkx109aj2mkaz4m0w4gi";
+      version = "0.6.3";
+      sha256 = "sha256-MpU7d4T+K+F3sNNLRYFI94SWAaLmWYGjD6FNtg9yvxk=";
       isLibrary = false;
       isExecutable = true;
       executableHaskellDepends = [
