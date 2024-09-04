From: "TBWanderer" <evgenypodyryaka@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cwe-client-cli: 0.3.2 -> 0.3.3
Date: Wed, 04 Sep 2024 21:20:35 +0000
Message-ID: <339629.patch.459901379c13@nixpkgs.nixlore.dev>
In-Reply-To: <339629@nixpkgs.nixlore.dev>
References: <339629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339629/commits/459901379c13ede2235ca448897f0a447b82e533
X-GitHub-Login: TBWanderer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cw/cwe-client-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cw/cwe-client-cli/package.nix b/pkgs/by-name/cw/cwe-client-cli/package.nix
index c7ec89733fa8..a7b41b4e4ab4 100644
--- a/pkgs/by-name/cw/cwe-client-cli/package.nix
+++ b/pkgs/by-name/cw/cwe-client-cli/package.nix
@@ -9,12 +9,12 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "cwe-client-cli";
-  version = "0.3.2";
+  version = "0.3.3";
   src = fetchFromGitHub {
     owner = "NotBalds";
     repo = "cwe-client-cli";
     rev = "v${version}";
-    hash = "sha256-7zzmYwuQ+Sg8hf1zuKtKUMgk0Is1YJB4WdOKdxtWRA0=";
+    hash = "sha256-pL0jPS+zNRI+ED08LBBKb1ql4fxEVrKAsC8Upy2i/2U=";
   };
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage rec {
     dbus
     openssl_3
   ];
-  cargoHash = "sha256-VgbNwqDVcORWJB5QjH39gZZtW1n2Me9FxVUhb4vIg1A=";
+  cargoHash = "sha256-TqaS5zdYHYjHtf4NXX8TRlGlDogn9w6TntaATCNFxS4=";
 
   meta = {
     description = "Simple command line client for CWE";
