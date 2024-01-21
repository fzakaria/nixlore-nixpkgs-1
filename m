From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mgba: unpin lua
Date: Sun, 21 Jan 2024 01:54:19 +0000
Message-ID: <282463.patch.9838c39daca7@nixpkgs.nixlore.dev>
In-Reply-To: <282463@nixpkgs.nixlore.dev>
References: <282463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282463/commits/9838c39daca7487229811c8da6eb70d22255fbbe
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/mgba/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/emulators/mgba/default.nix b/pkgs/applications/emulators/mgba/default.nix
index 93ee78a70c8c..4e0e8687b61e 100644
--- a/pkgs/applications/emulators/mgba/default.nix
+++ b/pkgs/applications/emulators/mgba/default.nix
@@ -9,7 +9,7 @@
 , libepoxy
 , libsForQt5
 , libzip
-, lua5_4
+, lua
 , minizip
 , pkg-config
 , stdenv
@@ -18,7 +18,6 @@
 }:
 
 let
-    lua = lua5_4;
     inherit (libsForQt5)
       qtbase
       qtmultimedia
