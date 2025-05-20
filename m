From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-tree: 0.6.1 -> 0.6.3
Date: Tue, 20 May 2025 16:26:40 +0000
Message-ID: <409118.patch.9390ebab3dc1@nixpkgs.nixlore.dev>
In-Reply-To: <409118@nixpkgs.nixlore.dev>
References: <409118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409118/commits/9390ebab3dc1c97af2a32161cc0f8c189929c114
X-GitHub-Login: amadejkastelic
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
