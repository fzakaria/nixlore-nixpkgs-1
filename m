From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] formatjson5: 0.2.6 -> 0.2.4
Date: Sat, 21 Sep 2024 22:44:16 +0000
Message-ID: <343604.patch.9fff7fbfe546@nixpkgs.nixlore.dev>
In-Reply-To: <343604@nixpkgs.nixlore.dev>
References: <343604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343604/commits/9fff7fbfe5466b3fd0acfdaf385985b53a7a627c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/formatjson5/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/formatjson5/package.nix b/pkgs/by-name/fo/formatjson5/package.nix
index 852b4096254c..673b0d71f56e 100644
--- a/pkgs/by-name/fo/formatjson5/package.nix
+++ b/pkgs/by-name/fo/formatjson5/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "formatjson5";
-  version = "0.2.6";
+  version = "0.2.4";
 
   src = fetchFromGitHub {
     owner = "google";
@@ -19,7 +19,7 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-Lredw/Fez+2U2++ShZcKTFCv8Qpai9YUvqvpGjG5W0o=";
   };
 
-  cargoHash = "sha256-zPgaZPDyNVPmBXz6QwOYnmh/sbJ8aPST8znLMfIWejk=";
+  cargoHash = "sha256-NOiy9jH4w43lcEiWviY/1C+YwDVBBNEQruzCDK0toOk=";
 
   buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
 
