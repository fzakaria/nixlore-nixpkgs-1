From: =?utf-8?q?Jos=C3=A9_Ribeiro?= <work@jlbribeiro.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zx: 8.2.2 -> 8.2.3
Date: Thu, 28 Nov 2024 15:09:44 +0000
Message-ID: <359863.patch.988cfb6f25a1@nixpkgs.nixlore.dev>
In-Reply-To: <359863@nixpkgs.nixlore.dev>
References: <359863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359863/commits/988cfb6f25a14388c6e7d006406902383c49bf5f
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/zx/compare/8.2.2...8.2.3
Changelog: https://github.com/google/zx/releases/tag/8.2.3
---
 pkgs/by-name/zx/zx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zx/zx/package.nix b/pkgs/by-name/zx/zx/package.nix
index 9a17530733f5..d08a3df54f12 100644
--- a/pkgs/by-name/zx/zx/package.nix
+++ b/pkgs/by-name/zx/zx/package.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage rec {
   pname = "zx";
-  version = "8.2.2";
+  version = "8.2.3";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "zx";
     rev = version;
-    hash = "sha256-7VJ29oB5/518KNafdhELekUGCXW8+KunLnOmn1WpGEc=";
+    hash = "sha256-mBuiufktaNa01+Qik39Ato5U+GLI9urIbT0zF6ppKgI=";
   };
 
-  npmDepsHash = "sha256-SDHorWbiN4x7m+2GcT15M4d4SU3jpbVU0iILnINv3UE=";
+  npmDepsHash = "sha256-BYNUSFPAeJXF6XmOEXH1fYyPn7rV+ouefXEmIUNoKzw=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
