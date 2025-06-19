From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nexus: 3.70.1-02 -> 3.70.5-02
Date: Thu, 19 Jun 2025 19:55:02 +0000
Message-ID: <418246.patch.371ab79d8d88@nixpkgs.nixlore.dev>
In-Reply-To: <418246@nixpkgs.nixlore.dev>
References: <418246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418246/commits/371ab79d8d8890fe742c29f56def1c275c634e7c
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://help.sonatype.com/en/sonatype-nexus-repository-3-70-0-release-notes.html

Per the documentation
(https://help.sonatype.com/en/instance-migrator.html), the OrientDB
migrator is only supported with Nexus 3.70.5 as the starting point
---
 pkgs/by-name/ne/nexus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nexus/package.nix b/pkgs/by-name/ne/nexus/package.nix
index 3076d36c5d3d..ae32ab154452 100644
--- a/pkgs/by-name/ne/nexus/package.nix
+++ b/pkgs/by-name/ne/nexus/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation rec {
   pname = "nexus";
-  version = "3.70.1-02";
+  version = "3.70.5-02";
 
   src = fetchurl {
     url = "https://download.sonatype.com/nexus/3/nexus-${version}-unix.tar.gz";
-    hash = "sha256-oBappm8WRcgyD5HWqJKPbMHjlwCUo9y5+FtB2Kq1PCE=";
+    hash = "sha256-9xM7XFxpa2Qe+5RdYH5iP2TFWe8nKVjsYbAMESUqMOM=";
   };
 
   preferLocalBuild = true;
