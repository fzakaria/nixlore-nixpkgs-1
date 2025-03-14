From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] megasync: 5.7.1.0 -> 5.8.0.2
Date: Fri, 14 Mar 2025 09:18:23 +0000
Message-ID: <389764.patch.40729443b088@nixpkgs.nixlore.dev>
In-Reply-To: <389764@nixpkgs.nixlore.dev>
References: <389764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389764/commits/40729443b088f59e5756d5079844234c5b2b073c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/meganz/MEGAsync/compare/v5.7.1.0_Linux...v5.8.0.2_Linux
---
 pkgs/by-name/me/megasync/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/megasync/package.nix b/pkgs/by-name/me/megasync/package.nix
index a38f3421f5d8..c64924058aaf 100644
--- a/pkgs/by-name/me/megasync/package.nix
+++ b/pkgs/by-name/me/megasync/package.nix
@@ -29,13 +29,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "megasync";
-  version = "5.7.1.0";
+  version = "5.8.0.2";
 
   src = fetchFromGitHub rec {
     owner = "meganz";
     repo = "MEGAsync";
     rev = "v${version}_Linux";
-    hash = "sha256-lbAI17CyHrppMnxQDV5g0IE+I7Y0DwU+h5MSFZclD2A=";
+    hash = "sha256-/q7LD1/06+0MepDz3fVrlvGKh+rvNk6d1hm7Ng54Nmk=";
     fetchSubmodules = false; # DesignTokensImporter cannot be fetched, see #1010 in github:meganz/megasync
     leaveDotGit = true;
     postFetch = ''
