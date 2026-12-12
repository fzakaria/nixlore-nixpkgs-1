From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.voip-utils: 0.5.1 -> 0.7.0
Date: Sat, 12 Dec 2026 18:24:25 +0000
Message-ID: <601454.patch.967a29e53cb9@nixpkgs.nixlore.dev>
In-Reply-To: <601454@nixpkgs.nixlore.dev>
References: <601454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601454/commits/967a29e53cb93ee3575251e536ec5b03ff94d574
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/voip-utils/compare/v0.5.1...v0.7.0

Changelog: https://github.com/home-assistant-libs/voip-utils/blob/v0.7.0/CHANGELOG.md
---
 pkgs/development/python-modules/voip-utils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/voip-utils/default.nix b/pkgs/development/python-modules/voip-utils/default.nix
index 0a90ceea72e0..69aecd92ddc4 100644
--- a/pkgs/development/python-modules/voip-utils/default.nix
+++ b/pkgs/development/python-modules/voip-utils/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "voip-utils";
-  version = "0.5.1";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "voip-utils";
     tag = "v${version}";
-    hash = "sha256-gtLcUUiZlrBIilowTT6jB2BcSEfGwqu3vop8I0zDwXo=";
+    hash = "sha256-CFA1mMNV8Mk6LY6eoGiiWXyDdxKxM/8SnStdTh6LgYw=";
   };
 
   postPatch = ''
