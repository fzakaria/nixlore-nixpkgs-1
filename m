From: "Braian A. Diez" <bdiez19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] various: remove linuxmobile as maintainer
Date: Tue, 22 Apr 2025 18:35:39 +0000
Message-ID: <400901.patch.57bb00223fe8@nixpkgs.nixlore.dev>
In-Reply-To: <400901@nixpkgs.nixlore.dev>
References: <400901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400901/commits/57bb00223fe8d7a8c2490ebe05d4f2d9cf9ec1be
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    | 6 ------
 pkgs/by-name/fu/fum/package.nix    | 1 -
 pkgs/by-name/tu/tuicam/package.nix | 1 -
 3 files changed, 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e6b577276734..eea1116a7ef8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13833,12 +13833,6 @@
     githubId = 74221543;
     name = "Moritz Goltdammer";
   };
-  linuxmobile = {
-    email = "bdiez19@gmail.com";
-    github = "linuxmobile";
-    githubId = 10554636;
-    name = "Braian A. Diez";
-  };
   linuxwhata = {
     email = "linuxwhata@qq.com";
     matrix = "@lwa:envs.net";
diff --git a/pkgs/by-name/fu/fum/package.nix b/pkgs/by-name/fu/fum/package.nix
index 5e44c8745a31..af0c2981564f 100644
--- a/pkgs/by-name/fu/fum/package.nix
+++ b/pkgs/by-name/fu/fum/package.nix
@@ -43,7 +43,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/qxb3/fum";
     changelog = "https://github.com/qxb3/fum/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ linuxmobile ];
     platforms = lib.platforms.linux;
     mainProgram = "fum";
   };
diff --git a/pkgs/by-name/tu/tuicam/package.nix b/pkgs/by-name/tu/tuicam/package.nix
index 338519fbeea1..1f6238dce0db 100644
--- a/pkgs/by-name/tu/tuicam/package.nix
+++ b/pkgs/by-name/tu/tuicam/package.nix
@@ -45,7 +45,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/hlsxx/tuicam";
     changelog = "https://github.com/hlsxx/tuicam/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ linuxmobile ];
     platforms = lib.platforms.linux;
     mainProgram = "tuicam";
   };
