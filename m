From: "amatgil" <amatgilvinyes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uiua: 0.13.0 -> 0.14.0-dev.5
Date: Tue, 03 Dec 2024 00:22:58 +0000
Message-ID: <361273.patch.f7fc2398ef5b@nixpkgs.nixlore.dev>
In-Reply-To: <361273@nixpkgs.nixlore.dev>
References: <361273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361273/commits/f7fc2398ef5b44fe2ff2eda450b9f891ef2a472b
X-GitHub-Login: amatgil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ui/uiua/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ui/uiua/package.nix b/pkgs/by-name/ui/uiua/package.nix
index 9c3de766bcff..a6c1fb1cba80 100644
--- a/pkgs/by-name/ui/uiua/package.nix
+++ b/pkgs/by-name/ui/uiua/package.nix
@@ -20,16 +20,16 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "uiua";
-  version = "0.13.0";
+  version = "0.14.0-dev.5";
 
   src = fetchFromGitHub {
     owner = "uiua-lang";
     repo = "uiua";
     rev = version;
-    hash = "sha256-5IqJ/lvozXzc7LRUzxpG04M3Nir+3h+GoL7dqTgC9J8=";
+    hash = "sha256-wHuq0KmBK33CZxJeoD0YNfxdvuXBwQAqMIqY1Ouggsg=";
   };
 
-  cargoHash = "sha256-0hbE2ZH7daw/VQLe51CxOIborABDF0x00kTyx9NCs9g=";
+  cargoHash = "sha256-rAS56m2OBayvGxzJ1u+0DV6uyYCIoOHuo0NV2qmYZa8=";
 
   nativeBuildInputs =
     lib.optionals (webcamSupport || stdenv.hostPlatform.isDarwin) [ rustPlatform.bindgenHook ]
