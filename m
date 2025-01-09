From: "Lukas Mertens" <git@lukas-mertens.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nexus: 3.70.1-02 -> 3.71.0-06
Date: Thu, 09 Jan 2025 20:31:50 +0000
Message-ID: <372472.patch.4adf21d91d2d@nixpkgs.nixlore.dev>
In-Reply-To: <372472@nixpkgs.nixlore.dev>
References: <372472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372472/commits/4adf21d91d2d95c17b9d96d34300e595c2020d20
X-GitHub-Login: lukas-mertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nexus/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nexus/package.nix b/pkgs/by-name/ne/nexus/package.nix
index 16df0d9eeddf..88ec877c2ab1 100644
--- a/pkgs/by-name/ne/nexus/package.nix
+++ b/pkgs/by-name/ne/nexus/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation rec {
   pname = "nexus";
-  version = "3.70.1-02";
+  version = "3.71.0-06";
 
   src = fetchurl {
-    url = "https://download.sonatype.com/nexus/3/nexus-${version}-java11-unix.tar.gz";
-    hash = "sha256-OMb4HXjC9q5GH0kdkyHTbpj/Lhnu42UnDZvJI3fTZYg=";
+    url = "https://download.sonatype.com/nexus/3/nexus-${version}-unix.tar.gz";
+    hash = "sha256-sCUodVgYRnf8IxA1yfXl5sxLwcr9dtE6BiM6TtCdCPY=";
   };
 
   preferLocalBuild = true;
