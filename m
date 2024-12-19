From: "Riccardo Casatta" <riccardo@casatta.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clightning: 24.11 -> 24.11.1
Date: Thu, 19 Dec 2024 07:57:17 +0000
Message-ID: <366454.patch.9cfd0a448db9@nixpkgs.nixlore.dev>
In-Reply-To: <366454@nixpkgs.nixlore.dev>
References: <366454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366454/commits/9cfd0a448db964105cfde6c5ebf9c0b5df614e11
X-GitHub-Login: RCasatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clightning/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clightning/package.nix b/pkgs/by-name/cl/clightning/package.nix
index 0b18bdc62224..4e3776fa781a 100644
--- a/pkgs/by-name/cl/clightning/package.nix
+++ b/pkgs/by-name/cl/clightning/package.nix
@@ -24,11 +24,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "clightning";
-  version = "24.11";
+  version = "24.11.1";
 
   src = fetchurl {
     url = "https://github.com/ElementsProject/lightning/releases/download/v${version}/clightning-v${version}.zip";
-    hash = "sha256-MWTzUn5kCBMr6u5k3qD7bVZjd7d+C+Z6I1noDcvXup4=";
+    hash = "sha256-FdrD+FA0t90oJnXjUA8oalU7DDjUv70fAteNxbhscgk=";
   };
 
   # when building on darwin we need cctools to provide the correct libtool
