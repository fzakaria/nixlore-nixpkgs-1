From: "Quentin Boyer" <quentin+dev@familleboyer.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/65] fittrackee: 0.8.10 -> 0.8.12
Date: Sat, 28 Dec 2024 23:19:36 +0000
Message-ID: <368949.patch.1f4e626d43b2@nixpkgs.nixlore.dev>
In-Reply-To: <368949@nixpkgs.nixlore.dev>
References: <368949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368949/commits/1f4e626d43b2c24247450548dec1c7c0d6078f31
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SamR1/FitTrackee/compare/refs/tags/v0.8.10...v0.8.12

Changelog: https://github.com/SamR1/FitTrackee/blob/refs/tags/v0.8.12/CHANGELOG.md
---
 pkgs/by-name/fi/fittrackee/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fi/fittrackee/package.nix b/pkgs/by-name/fi/fittrackee/package.nix
index 586464b5ad49..7cd75f7c6c99 100644
--- a/pkgs/by-name/fi/fittrackee/package.nix
+++ b/pkgs/by-name/fi/fittrackee/package.nix
@@ -28,14 +28,14 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "fittrackee";
-  version = "0.8.10";
+  version = "0.8.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SamR1";
     repo = "FitTrackee";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-K110H5Y8vQrRx2/O+2ezhpGp4G5sJUlzE+1cSYu7+4I=";
+    tag = "v${version}";
+    hash = "sha256-knhXFhBb11KWidw6ym8EdZJJ9CDSU4TarupegYJx94A=";
   };
 
   build-system = [
@@ -108,7 +108,7 @@ python.pkgs.buildPythonApplication rec {
   meta = {
     description = "Self-hosted outdoor activity tracker";
     homepage = "https://github.com/SamR1/FitTrackee";
-    changelog = "https://github.com/SamR1/FitTrackee/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/SamR1/FitTrackee/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ traxys ];
   };
