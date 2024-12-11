From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firmware-updater: 0-unstable-2024-10-03 -> 0-unstable-2024-20-11
Date: Wed, 11 Dec 2024 01:23:46 +0000
Message-ID: <364084.patch.34302b95f79a@nixpkgs.nixlore.dev>
In-Reply-To: <364084@nixpkgs.nixlore.dev>
References: <364084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364084/commits/34302b95f79ab9cb6349b050c4ba1834b8ff5cb8
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firmware-updater/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fi/firmware-updater/package.nix b/pkgs/by-name/fi/firmware-updater/package.nix
index 28feae862422..8232106d885c 100644
--- a/pkgs/by-name/fi/firmware-updater/package.nix
+++ b/pkgs/by-name/fi/firmware-updater/package.nix
@@ -7,11 +7,11 @@
 
 flutter.buildFlutterApplication rec {
   pname = "firmware-updater";
-  version = "0-unstable-2024-10-03";
+  version = "0-unstable-2024-20-11";
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
-  sourceRoot = "./source/packages/firmware_updater";
+  sourceRoot = "./source/apps/firmware_updater";
 
   gitHashes = {
     fwupd = "sha256-l/+HrrJk1mE2Mrau+NmoQ7bu9qhHU6wX68+m++9Hjd4=";
@@ -20,8 +20,8 @@ flutter.buildFlutterApplication rec {
   src = fetchFromGitHub {
     owner = "canonical";
     repo = "firmware-updater";
-    rev = "ce300838d95c5955423eedcac8b05589b14a8c52";
-    hash = "sha256-o3OU43pEzo8FC5e6kknB8BV9n7U4RMqg/+CDbHraAKw=";
+    rev = "ab5d44d594d68d106aafb511252a94a24e94d601";
+    hash = "sha256-4a0OojgNvOpvM4+8uSslxxKb6uwKDfDkvHo29rMXynQ=";
   };
 
   meta = with lib; {
