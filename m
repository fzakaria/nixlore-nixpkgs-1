From: =?utf-8?q?Kry=C5=A1tof_Baksa?= <62813600+Golbinex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devede: 4.17.0 -> 4.19.0
Date: Thu, 16 Jan 2025 03:02:00 +0000
Message-ID: <374205.patch.d4098b44ef8a@nixpkgs.nixlore.dev>
In-Reply-To: <374205@nixpkgs.nixlore.dev>
References: <374205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374205/commits/d4098b44ef8a3444ab21fae72058869d95379b70
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 59155b95914eb41a4d4e3df0d1c064d449546195)
---
 pkgs/by-name/de/devede/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/devede/package.nix b/pkgs/by-name/de/devede/package.nix
index b856203e0eae..ffe94827b46f 100644
--- a/pkgs/by-name/de/devede/package.nix
+++ b/pkgs/by-name/de/devede/package.nix
@@ -25,14 +25,14 @@ let
 in
 buildPythonApplication rec {
   pname = "devede";
-  version = "4.17.0";
+  version = "4.19.0";
   namePrefix = "";
 
   src = fetchFromGitLab {
     owner = "rastersoft";
     repo = "devedeng";
     rev = version;
-    hash = "sha256-CdntdD5DRA/eXTBRBRszkbYFeFxj+0odb8XHkAFdobU=";
+    hash = "sha256-hjt2bXQov4lC6O4VY/eu/PZ2taSKng9gRhFDFhQR9SY=";
   };
 
   nativeBuildInputs = [
