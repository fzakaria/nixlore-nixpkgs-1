From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] j: 9.5.1 -> 9.6.2
Date: Thu, 13 Mar 2025 02:04:25 +0000
Message-ID: <389414.patch.58832d6f7d56@nixpkgs.nixlore.dev>
In-Reply-To: <389414@nixpkgs.nixlore.dev>
References: <389414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389414/commits/58832d6f7d56e1cb27d77a18de4a4f195af73f93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/j/j/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/j/j/package.nix b/pkgs/by-name/j/j/package.nix
index 81871a18e502..53d18a9254c1 100644
--- a/pkgs/by-name/j/j/package.nix
+++ b/pkgs/by-name/j/j/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "j";
-  version = "9.5.1";
+  version = "9.6.2";
 
   src = fetchFromGitHub {
     owner = "jsoftware";
     repo = "jsource";
     rev = "${version}";
-    hash = "sha256-QRQhE8138+zaGQOdq9xUOrifkVIprzbJWbmMK+WhEOU=";
+    hash = "sha256-Afa2QzzgJYijcavurgGH/qwyofNn4rtFMIHzlqJwFGU=";
   };
 
   nativeBuildInputs = [ which ];
