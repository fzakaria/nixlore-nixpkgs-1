From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] level-zero: 1.18.3 -> 1.19.2
Date: Wed, 27 Nov 2024 21:58:18 +0000
Message-ID: <359682.patch.07fb8bb1a6e8@nixpkgs.nixlore.dev>
In-Reply-To: <359682@nixpkgs.nixlore.dev>
References: <359682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359682/commits/07fb8bb1a6e8c05ee6c8169a80cc167a2e5f74fe
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/oneapi-src/level-zero/compare/refs/tags/v1.18.3...v1.19.2

Changelog: https://github.com/oneapi-src/level-zero/blob/v1.19.2/CHANGELOG.md
---
 pkgs/by-name/le/level-zero/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/level-zero/package.nix b/pkgs/by-name/le/level-zero/package.nix
index a92eb386830e..1be331ffa0c4 100644
--- a/pkgs/by-name/le/level-zero/package.nix
+++ b/pkgs/by-name/le/level-zero/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "level-zero";
-  version = "1.18.3";
+  version = "1.19.2";
 
   src = fetchFromGitHub {
     owner = "oneapi-src";
     repo = "level-zero";
     rev = "refs/tags/v${version}";
-    hash = "sha256-ep9RYHnqmOEqfdFtYzOZnv0aWu4TA8JMyWOj0E2uSYk=";
+    hash = "sha256-MnTPu7jsjHR+PDHzj/zJiBKi9Ou/cjJvrf87yMdSnz0=";
   };
 
   nativeBuildInputs = [ cmake addDriverRunpath ];
