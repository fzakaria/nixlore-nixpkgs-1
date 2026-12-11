From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] esphome-device-builder: 1.28.1 -> 1.28.2
Date: Fri, 11 Dec 2026 22:16:24 +0000
Message-ID: <601056.patch.3468c5f71f17@nixpkgs.nixlore.dev>
In-Reply-To: <601056@nixpkgs.nixlore.dev>
References: <601056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601056/commits/3468c5f71f17dc3eecba37d988b134587edfa7ad
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/esphome/device-builder/compare/1.28.1...1.28.2

Changelog: https://github.com/esphome/device-builder/releases/tag/1.28.2
(cherry picked from commit f855812dda774373792be6ec916d8ec568218d93)
---
 pkgs/by-name/es/esphome-device-builder/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/es/esphome-device-builder/package.nix b/pkgs/by-name/es/esphome-device-builder/package.nix
index 8ba83ffcda64..18514d0184b2 100644
--- a/pkgs/by-name/es/esphome-device-builder/package.nix
+++ b/pkgs/by-name/es/esphome-device-builder/package.nix
@@ -34,14 +34,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "esphome-device-builder";
-  version = "1.28.1";
+  version = "1.28.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "esphome";
     repo = "device-builder";
     tag = finalAttrs.version;
-    hash = "sha256-CSRklaJAnV9++fzsz1pI9LpgyyfGMHdmQbwOh7Lgbzs=";
+    hash = "sha256-M94EeuDv9eoLcP3hOO9cqlCsceo/N/8Fe11PT5biDgc=";
   };
 
   nativeBuildInputs = with pythonPackages; [
@@ -63,6 +63,8 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     fnv-hash-fast
     ifaddr
     icmplib
+    meteorjson
+    meteorjson-orjson
     mashumaro
     orjson
     pyyaml
