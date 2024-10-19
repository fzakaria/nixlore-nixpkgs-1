From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] glab: fix formatting
Date: Sat, 19 Oct 2024 16:07:19 +0000
Message-ID: <349813.patch.516682d47fa4@nixpkgs.nixlore.dev>
In-Reply-To: <349813@nixpkgs.nixlore.dev>
References: <349813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349813/commits/516682d47fa439dc87c68b05a36d5b629f208f08
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glab/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gl/glab/package.nix b/pkgs/by-name/gl/glab/package.nix
index c0a321858f0e..febf5a527a7b 100644
--- a/pkgs/by-name/gl/glab/package.nix
+++ b/pkgs/by-name/gl/glab/package.nix
@@ -1,4 +1,10 @@
-{ lib, buildGo123Module, fetchFromGitLab, installShellFiles, stdenv }:
+{
+  lib,
+  buildGo123Module,
+  fetchFromGitLab,
+  installShellFiles,
+  stdenv,
+}:
 
 buildGo123Module rec {
   pname = "glab";
