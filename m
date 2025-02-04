From: "Kiara Grouwstra" <kiara.grouwstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limesurvey: 6.6.5 -> 6.10.2
Date: Tue, 04 Feb 2025 12:41:09 +0000
Message-ID: <379337.patch.e160f7b81ce2@nixpkgs.nixlore.dev>
In-Reply-To: <379337@nixpkgs.nixlore.dev>
References: <379337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379337/commits/e160f7b81ce214844f66445bdef101b68fd53751
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/limesurvey/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/limesurvey/package.nix b/pkgs/by-name/li/limesurvey/package.nix
index d9b1d6b029c9..d8b44edb8470 100644
--- a/pkgs/by-name/li/limesurvey/package.nix
+++ b/pkgs/by-name/li/limesurvey/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "limesurvey";
-  version = "6.6.5+240924";
+  version = "6.10.2+250127";
 
   src = fetchFromGitHub {
     owner = "LimeSurvey";
     repo = "LimeSurvey";
     rev = version;
-    hash = "sha256-CuuTFCDY7jnF2njZdyB6e8/nRf0n0ybKgZ0QscC2IAI=";
+    hash = "sha256-2ZRN2zbrrGWTXgsPeRWsQbg1qw2vVIAwzUI0LWgCL9g=";
   };
 
   phpConfig = writeText "config.php" ''
