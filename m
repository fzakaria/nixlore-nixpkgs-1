From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mpris-timer: 1.1.1 -> 1.5
Date: Sun, 08 Dec 2024 23:04:12 +0000
Message-ID: <363397.patch.55421ff6833c@nixpkgs.nixlore.dev>
In-Reply-To: <363397@nixpkgs.nixlore.dev>
References: <363397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363397/commits/55421ff6833c884d4c6e563d5e7c38d86de7d502
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/efogdev/mpris-timer/compare/1.1.1...1.5
(cherry picked from commit 9bec61285e3cc19026c1f74414d3fbf2253fcd22)
---
 pkgs/by-name/mp/mpris-timer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mpris-timer/package.nix b/pkgs/by-name/mp/mpris-timer/package.nix
index 97545feb7285..2e1ad0532330 100644
--- a/pkgs/by-name/mp/mpris-timer/package.nix
+++ b/pkgs/by-name/mp/mpris-timer/package.nix
@@ -14,13 +14,13 @@
 
 buildGoModule rec {
   pname = "mpris-timer";
-  version = "1.1.1";
+  version = "1.5";
 
   src = fetchFromGitHub {
     owner = "efogdev";
     repo = "mpris-timer";
     rev = "refs/tags/${version}";
-    hash = "sha256-Ak9DASAfW+dOhfbQDRAZJ1YD8j5Fcpz05jlXlUG1ydo=";
+    hash = "sha256-drp/JB7C1MMEOWbZUmrFtaEDRpgf90MSR6dFqdagCpI=";
   };
 
   vendorHash = "sha256-APcQgNEn7ULIjBk7f4q6MMSX9k58+F7vzgUDiIZ3Jxc=";
