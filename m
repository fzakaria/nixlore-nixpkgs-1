From: "TudbuT" <forge-public@mail.tudbut.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spl: 0.3.2 -> 0.4.0
Date: Sun, 29 Sep 2024 20:11:42 +0000
Message-ID: <345354.patch.cacd1aa4e6fc@nixpkgs.nixlore.dev>
In-Reply-To: <345354@nixpkgs.nixlore.dev>
References: <345354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345354/commits/cacd1aa4e6fcc2855370d8ea4023d416eca09dcd
X-GitHub-Login: TudbuT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spl/package.nix b/pkgs/by-name/sp/spl/package.nix
index 60204b378ae4..c3e517d86291 100644
--- a/pkgs/by-name/sp/spl/package.nix
+++ b/pkgs/by-name/sp/spl/package.nix
@@ -5,14 +5,14 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "spl";
-  version = "0.3.2";
+  version = "0.4.0";
   src = fetchgit {
     url = "https://git.tudbut.de/tudbut/spl";
     rev = "v${version}";
-    hash = "sha256-thTKM07EtgAVvjpIx8pVssTmN0jPK/OrPYhRfwp7T+U=";
+    hash = "sha256-/WjrQeE3zI71pvCil2yE9ZMaWkmyRG/tNmZ+XFF0nYw=";
   };
 
-  cargoHash = "sha256-7MYwWA3F7uJewmBRR0iQD4iXJZokHqIt9Q9dMoj6JVs=";
+  cargoHash = "sha256-8xv7tXVklJDewnHqoRIMefsNWTD28+5WyV5ZI9imOh0=";
 
   meta = {
     description = "Simple, concise, concatenative scripting language";
