From: "areif-dev" <aj@ajreifsnyder.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] river-bsp-layout: 2.1.0 -> 2.1.1
Date: Wed, 29 Jan 2025 07:03:39 +0000
Message-ID: <377697.patch.ecd9dcd9ed61@nixpkgs.nixlore.dev>
In-Reply-To: <377697@nixpkgs.nixlore.dev>
References: <377697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377697/commits/ecd9dcd9ed616077b102993591f79d798c63b05e
X-GitHub-Login: areif-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/river-bsp-layout/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/river-bsp-layout/package.nix b/pkgs/by-name/ri/river-bsp-layout/package.nix
index a5c64c60fe6a..9a860623bd61 100644
--- a/pkgs/by-name/ri/river-bsp-layout/package.nix
+++ b/pkgs/by-name/ri/river-bsp-layout/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "river-bsp-layout";
-  version = "2.1.0";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "areif-dev";
     repo = "river-bsp-layout";
     rev = "v${version}";
-    hash = "sha256-LRVZPAS4V5PtrqyOkKUfrZuwLqPZbLoyjn2DPxCFE2o=";
+    hash = "sha256-/R9v3NGsSG4JJtdk0sJX7ahRolRmJMwMP48JRmLffXc=";
   };
 
-  cargoHash = "sha256-CtVyRwfIS8R48LUecKXoak+HHB5yNZ5RgguIWOhyFA8=";
+  cargoHash = "sha256-RnAtph7ugzkUoF0ikQeHOY1TPAQjBmZ+rXdUjsBNdDs=";
 
   meta = {
     homepage = "https://github.com/areif-dev/river-bsp-layout";
