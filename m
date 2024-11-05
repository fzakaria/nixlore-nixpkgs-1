From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] level-zero: 1.18.3 -> 1.18.5
Date: Tue, 05 Nov 2024 15:26:11 +0000
Message-ID: <353858.patch.c1eb37fb312b@nixpkgs.nixlore.dev>
In-Reply-To: <353858@nixpkgs.nixlore.dev>
References: <353858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353858/commits/c1eb37fb312b28734191b4fa45546c7b7b293509
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/oneapi-src/level-zero/compare/refs/tags/v1.18.3...v1.18.5

Changelog: https://github.com/oneapi-src/level-zero/blob/v1.18.5/CHANGELOG.md
---
 pkgs/development/libraries/level-zero/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/level-zero/default.nix b/pkgs/development/libraries/level-zero/default.nix
index a92eb386830e..a4c102b44ac8 100644
--- a/pkgs/development/libraries/level-zero/default.nix
+++ b/pkgs/development/libraries/level-zero/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "level-zero";
-  version = "1.18.3";
+  version = "1.18.5";
 
   src = fetchFromGitHub {
     owner = "oneapi-src";
     repo = "level-zero";
     rev = "refs/tags/v${version}";
-    hash = "sha256-ep9RYHnqmOEqfdFtYzOZnv0aWu4TA8JMyWOj0E2uSYk=";
+    hash = "sha256-3Ija6jhJNQ0g4yO10vFHZcxuCE6lmWCGlOz0zUq2iDc=";
   };
 
   nativeBuildInputs = [ cmake addDriverRunpath ];
