From: "ppenguin" <hieronymusv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] soqt: unstable-2020 -> v1.6.1
Date: Sun, 26 Nov 2023 15:36:11 +0000
Message-ID: <270167.patch.6b1bcb6fe12d@nixpkgs.nixlore.dev>
In-Reply-To: <270167@nixpkgs.nixlore.dev>
References: <270167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270167/commits/6b1bcb6fe12d7b9bd0a11b36496fc4adb0fd2850
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/soqt/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/soqt/default.nix b/pkgs/development/libraries/soqt/default.nix
index fe7901bddd58..60deb98bd619 100644
--- a/pkgs/development/libraries/soqt/default.nix
+++ b/pkgs/development/libraries/soqt/default.nix
@@ -2,14 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "soqt";
-  version = "2020-12-05-unstable";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "coin3d";
     repo = "soqt";
-    # rev = "SoQt-${version}";
-    rev = "fb8f655632bb9c9c60e0ff9fa69a5ba22d3ff99d";
-    sha256 = "sha256-YoBq8P3Tag2Sepqxf/qIcJDBhH/gladBmDUj78aacZs=";
+    rev = "v${version}";
+    sha256 = "sha256-lR1AiXAmkBFndroijRV6E0NLpyiNRfSCrcO+RJdBkZE=";
     fetchSubmodules = true;
   };
 
