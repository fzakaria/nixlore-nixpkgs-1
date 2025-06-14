From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.yojson: 2.2.2 -> 3.0.0 Diff: https://github.com/ocaml-community/yojson/compare/2.2.2...3.0.0 Changelog: https://github.com/ocaml-community/yojson/releases/tag/3.0.0
Date: Sat, 14 Jun 2025 01:10:15 +0000
Message-ID: <416568.patch.7d4a3c909aeb@nixpkgs.nixlore.dev>
In-Reply-To: <416568@nixpkgs.nixlore.dev>
References: <416568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416568/commits/7d4a3c909aeb86efa6ad8c4af86bc0c57e5ee0ee
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/yojson/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/yojson/default.nix b/pkgs/development/ocaml-modules/yojson/default.nix
index 3074e9553c46..8ecf8d7e099d 100644
--- a/pkgs/development/ocaml-modules/yojson/default.nix
+++ b/pkgs/development/ocaml-modules/yojson/default.nix
@@ -7,11 +7,11 @@
 
 buildDunePackage rec {
   pname = "yojson";
-  version = "2.2.2";
+  version = "3.0.0";
 
   src = fetchurl {
     url = "https://github.com/ocaml-community/yojson/releases/download/${version}/yojson-${version}.tbz";
-    hash = "sha256-mr+tjJp51HI60vZEjmacHmjb/IfMVKG3wGSwyQkSxZU=";
+    hash = "sha256-mUFNp2CbkqAkdO9LSezaFe3Iy7pSKTQbEk5+RpXDlhA=";
   };
 
   propagatedBuildInputs = [ seq ];
