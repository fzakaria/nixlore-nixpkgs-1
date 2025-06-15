From: "Felix Salcher" <dev.felix.salcher@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] update formatting using treefmt
Date: Sun, 15 Jun 2025 15:42:14 +0000
Message-ID: <417003.patch.9e44043ede1e@nixpkgs.nixlore.dev>
In-Reply-To: <417003@nixpkgs.nixlore.dev>
References: <417003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417003/commits/9e44043ede1e0144d786f836f8a1cd4af22a1c78
X-GitHub-Login: salfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sessionizer/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/sessionizer/package.nix b/pkgs/by-name/se/sessionizer/package.nix
index c3464c0fe604..03946d188dae 100644
--- a/pkgs/by-name/se/sessionizer/package.nix
+++ b/pkgs/by-name/se/sessionizer/package.nix
@@ -1,4 +1,8 @@
-{ lib, pkgs, buildGoModule, }:
+{
+  lib,
+  pkgs,
+  buildGoModule,
+}:
 buildGoModule {
   pname = "sessionizer";
   version = "0.1.4";
@@ -19,8 +23,7 @@ buildGoModule {
   buildInputs = [ pkgs.fzf ];
 
   meta = with lib; {
-    description =
-      "Sessionizer helps you to search through your projects and creates custom tmux sessions for them";
+    description = "Sessionizer helps you to search through your projects and creates custom tmux sessions for them";
     homepage = "https://github.com/salfel/sessionizer";
     license = licenses.gpl3;
     maintainers = with maintainers; [ salfel ];
