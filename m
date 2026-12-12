From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] cinnamon-desktop: 6.8.1 -> 6.8.3
Date: Sat, 12 Dec 2026 15:41:58 +0000
Message-ID: <601406.patch.12cf2c94247d@nixpkgs.nixlore.dev>
In-Reply-To: <601406@nixpkgs.nixlore.dev>
References: <601406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601406/commits/12cf2c94247d61e9acf959bf181246345453527a
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/cinnamon-desktop/compare/6.8.1...6.8.3
---
 pkgs/by-name/ci/cinnamon-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/cinnamon-desktop/package.nix b/pkgs/by-name/ci/cinnamon-desktop/package.nix
index e7fe70ad3b12..5a75e578e1c6 100644
--- a/pkgs/by-name/ci/cinnamon-desktop/package.nix
+++ b/pkgs/by-name/ci/cinnamon-desktop/package.nix
@@ -30,13 +30,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cinnamon-desktop";
-  version = "6.8.1";
+  version = "6.8.3";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "cinnamon-desktop";
     tag = finalAttrs.version;
-    hash = "sha256-queTutRSY/VLOOMvw5sylfDQKpMfpXfh7sPAfPreRtc=";
+    hash = "sha256-KfGqB9XD5xAhuBO38rKifDkctdOKvUU5DSR0vs9Zt7Q=";
   };
 
   patches = [
