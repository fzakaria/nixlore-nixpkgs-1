From: "David Wood" <david@davidtw.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] jirafeau: remove davidtwco as maintainer
Date: Mon, 24 Mar 2025 14:35:58 +0000
Message-ID: <392726.patch.c6fb4f6e63c9@nixpkgs.nixlore.dev>
In-Reply-To: <392726@nixpkgs.nixlore.dev>
References: <392726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392726/commits/c6fb4f6e63c9785f8722d5aebade14ed40b2fbeb
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/jirafeau.nix             | 2 +-
 pkgs/by-name/ji/jirafeau/package.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/jirafeau.nix b/nixos/tests/jirafeau.nix
index ba15b837d10f..6cace65ed6f3 100644
--- a/nixos/tests/jirafeau.nix
+++ b/nixos/tests/jirafeau.nix
@@ -3,7 +3,7 @@ import ./make-test-python.nix (
 
   {
     name = "jirafeau";
-    meta.maintainers = with lib.maintainers; [ davidtwco ];
+    meta.maintainers = [ ];
 
     nodes.machine =
       { pkgs, ... }:
diff --git a/pkgs/by-name/ji/jirafeau/package.nix b/pkgs/by-name/ji/jirafeau/package.nix
index 8b38fb606189..33cc8d383e59 100644
--- a/pkgs/by-name/ji/jirafeau/package.nix
+++ b/pkgs/by-name/ji/jirafeau/package.nix
@@ -36,6 +36,6 @@ stdenv.mkDerivation rec {
     license = licenses.agpl3Plus;
     homepage = "https://gitlab.com/mojo42/Jirafeau";
     platforms = platforms.all;
-    maintainers = with maintainers; [ davidtwco ];
+    maintainers = [ ];
   };
 }
