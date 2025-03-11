From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] python313Packages.ayla-iot-unofficial: 1.4.5 -> 1.4.7
Date: Tue, 11 Mar 2025 17:24:12 +0000
Message-ID: <389025.patch.468474fc7a5f@nixpkgs.nixlore.dev>
In-Reply-To: <389025@nixpkgs.nixlore.dev>
References: <389025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389025/commits/468474fc7a5fe0eafee90157e184f1b0b0f5b543
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rewardone/ayla-iot-unofficial/compare/refs/tags/v1.4.5...v1.4.7

Changelog: https://github.com/rewardone/ayla-iot-unofficial/releases/tag/v1.4.7
---
 .../python-modules/ayla-iot-unofficial/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ayla-iot-unofficial/default.nix b/pkgs/development/python-modules/ayla-iot-unofficial/default.nix
index 56bc5121672d..ac006fcf1531 100644
--- a/pkgs/development/python-modules/ayla-iot-unofficial/default.nix
+++ b/pkgs/development/python-modules/ayla-iot-unofficial/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "ayla-iot-unofficial";
-  version = "1.4.5";
+  version = "1.4.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rewardone";
     repo = "ayla-iot-unofficial";
     tag = "v${version}";
-    hash = "sha256-FV3jes1cpvYbpCmJ+gdzBdsii1kyYe46R1NIpxiELBY=";
+    hash = "sha256-N3xgtqb6QL58FgG7kv7vD8wwNxqZZWAcz2E1NvPwcfI=";
   };
 
   build-system = [ setuptools ];
