From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] nixos/gpu-screen-recorder: format with nixfmt-rfc-style
Date: Thu, 05 Sep 2024 19:00:04 +0000
Message-ID: <339874.patch.8d564190a941@nixpkgs.nixlore.dev>
In-Reply-To: <339874@nixpkgs.nixlore.dev>
References: <339874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339874/commits/8d564190a9413ab372dfb7201e6dcb899677e2f3
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/gpu-screen-recorder.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
index 39d0e2545241..156123de7a38 100644
--- a/nixos/modules/programs/gpu-screen-recorder.nix
+++ b/nixos/modules/programs/gpu-screen-recorder.nix
@@ -1,14 +1,20 @@
-{ config, lib, pkgs, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 
 let
   cfg = config.programs.gpu-screen-recorder;
   package = cfg.package.override {
     inherit (config.security) wrapperDir;
   };
-in {
+in
+{
   options = {
     programs.gpu-screen-recorder = {
-      package = lib.mkPackageOption pkgs "gpu-screen-recorder" {};
+      package = lib.mkPackageOption pkgs "gpu-screen-recorder" { };
 
       enable = lib.mkOption {
         type = lib.types.bool;
