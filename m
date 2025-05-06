From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/84] python313Packages.bleak-esphome: 2.13.1 -> 2.15.1
Date: Tue, 06 May 2025 14:22:35 +0000
Message-ID: <404653.patch.b483cfd3ae19@nixpkgs.nixlore.dev>
In-Reply-To: <404653@nixpkgs.nixlore.dev>
References: <404653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404653/commits/b483cfd3ae19abbc7c70b4d6a02d4429cd59084c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bluetooth-devices/bleak-esphome/compare/refs/tags/v2.13.1...refs/tags/v2.15.1

Changelog: https://github.com/bluetooth-devices/bleak-esphome/blob/v2.15.1/CHANGELOG.md
---
 pkgs/development/python-modules/bleak-esphome/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bleak-esphome/default.nix b/pkgs/development/python-modules/bleak-esphome/default.nix
index 89d74bc36a3f..13a95473f2e2 100644
--- a/pkgs/development/python-modules/bleak-esphome/default.nix
+++ b/pkgs/development/python-modules/bleak-esphome/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "bleak-esphome";
-  version = "2.13.1";
+  version = "2.15.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bluetooth-devices";
     repo = "bleak-esphome";
     tag = "v${version}";
-    hash = "sha256-ziUSqIox5tWp64EJ+Hacy1Wbh8NMpH/GUY9TUaN7Y3M=";
+    hash = "sha256-Q+W7i0+Qsm1wfVNC+ub9J9DOcP7D4gZkjw3j37aHhYc=";
   };
 
   postPatch = ''
