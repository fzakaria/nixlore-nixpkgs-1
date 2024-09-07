From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picocrypt-cli: 2.06 -> 2.07
Date: Sat, 07 Sep 2024 09:51:02 +0000
Message-ID: <340282.patch.e3e191400987@nixpkgs.nixlore.dev>
In-Reply-To: <340282@nixpkgs.nixlore.dev>
References: <340282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340282/commits/e3e191400987f90e4b4ae40d25fdc530744f80fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picocrypt-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/picocrypt-cli/package.nix b/pkgs/by-name/pi/picocrypt-cli/package.nix
index 392082ecb8bc..21812f4b1492 100644
--- a/pkgs/by-name/pi/picocrypt-cli/package.nix
+++ b/pkgs/by-name/pi/picocrypt-cli/package.nix
@@ -5,13 +5,13 @@
 
 buildGoModule rec {
   pname = "picocrypt-cli";
-  version = "2.06";
+  version = "2.07";
 
   src = fetchFromGitHub {
     owner = "Picocrypt";
     repo = "CLI";
     rev = version;
-    hash = "sha256-vxHYTgNVhTTN1yQkqjvlzqq7pV0XiQqTHI9HqIUVyR4=";
+    hash = "sha256-z6xtqo0VBLneXNaP6NdyuHTX905cqrzxvECIHVBGNlY=";
   };
 
   sourceRoot = "${src.name}/picocrypt";
