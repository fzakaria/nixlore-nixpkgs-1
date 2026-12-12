From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansel: 0-unstable-2026-12-01 -> 0-unstable-2026-12-12
Date: Sat, 12 Dec 2026 02:47:18 +0000
Message-ID: <601141.patch.d9359e743bc4@nixpkgs.nixlore.dev>
In-Reply-To: <601141@nixpkgs.nixlore.dev>
References: <601141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601141/commits/d9359e743bc49552182741ef509dacf1fd75fd7e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index 1083e396a5c9..471a6ec18a04 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -64,13 +64,13 @@
 }:
 stdenv.mkDerivation {
   pname = "ansel";
-  version = "0-unstable-2026-12-01";
+  version = "0-unstable-2026-12-12";
 
   src = fetchFromGitHub {
     owner = "aurelienpierreeng";
     repo = "ansel";
-    rev = "8178b1d02e6ccc03ee83144063942600902a4f41";
-    hash = "sha256-CDVvsy/Nug7FNCJ1n9KHQJXVaoVzfzAnIp8zBmgRgz0=";
+    rev = "5113329b2425893764906e4680579de83d89bb37";
+    hash = "sha256-1WZ3QLvoWW+X4Jk4Q9Ru0aWjr2nSO+yPHaL45r9+G7A=";
     fetchSubmodules = true;
   };
 
