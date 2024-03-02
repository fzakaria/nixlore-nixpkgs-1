From: "Stevan Dedovic" <stevanproductions@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] argc: 1.15.0 -> 1.17.0
Date: Sat, 02 Mar 2024 20:38:40 +0000
Message-ID: <292869.patch.1bbaa82fbe89@nixpkgs.nixlore.dev>
In-Reply-To: <292869@nixpkgs.nixlore.dev>
References: <292869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292869/commits/1bbaa82fbe8975fe0300d8fe21121ced3f7f76c0
X-GitHub-Login: sdedovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yueh-Shun Li <shamrocklee@posteo.net>
---
 pkgs/development/tools/argc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/argc/default.nix b/pkgs/development/tools/argc/default.nix
index a34c0e10c046..2576bd5df266 100644
--- a/pkgs/development/tools/argc/default.nix
+++ b/pkgs/development/tools/argc/default.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "argc";
-  version = "1.15.0";
+  version = "1.17.0";
 
   src = fetchFromGitHub {
     owner = "sigoden";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-OvWXlb1LfUDLOAwAD/LAxoR8Wg8CAgWPXg6d76X/CJI=";
+    hash = "sha256-GqhhrFSODHgRnkCBHWL2m5b8/zgniLyFoyKMA8LikXk=";
   };
 
-  cargoHash = "sha256-8NbVVSu2y8jgx6z8K4pjKidnRY74DQtYB6ueW7oIPx0=";
+  cargoHash = "sha256-7Xa3i/7PZAAB13SDdywv0tv0d+9G556mqFkYIg2Kn3U=";
 
   nativeBuildInputs = [ installShellFiles ];
 
