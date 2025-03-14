From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arocc: 0-unstable-06-01 -> 0-unstable-2025-03-05
Date: Fri, 14 Mar 2025 18:15:11 +0000
Message-ID: <389885.patch.986db6c7c8b8@nixpkgs.nixlore.dev>
In-Reply-To: <389885@nixpkgs.nixlore.dev>
References: <389885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389885/commits/986db6c7c8b8966681d19475953a4af01203ca0b
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/arocc/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/arocc/default.nix b/pkgs/development/compilers/arocc/default.nix
index 6d73c2d3562d..2372e60c421d 100644
--- a/pkgs/development/compilers/arocc/default.nix
+++ b/pkgs/development/compilers/arocc/default.nix
@@ -2,18 +2,18 @@
   lib,
   fetchFromGitHub,
   callPackage,
-  zig_0_13,
+  zig_0_14,
 }:
 let
   versions = [
     {
-      zig = zig_0_13;
-      version = "0-unstable-06-01";
+      zig = zig_0_14;
+      version = "0-unstable-2025-03-05";
       src = fetchFromGitHub {
         owner = "Vexu";
         repo = "arocc";
-        rev = "55cb6d1b682b83f75ad4f60e34c6fcd2336e8531";
-        hash = "sha256-xs3zNQIC5drrQYT4nxL7Q69xSEdbdMv5+3hQpsX3q5A=";
+        rev = "8c6bab43ba351fc045a1d262d8a8da4a11215e37";
+        hash = "sha256-J5Cj9UMwAMwH2JGby13FIKl5Qbj4N4XpSSY7zL21aoY=";
       };
     }
   ];
