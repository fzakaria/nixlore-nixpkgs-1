From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dependency-track: 4.12.2 -> 4.12.4
Date: Sat, 01 Feb 2025 15:22:49 +0000
Message-ID: <378560.patch.e40644631c9e@nixpkgs.nixlore.dev>
In-Reply-To: <378560@nixpkgs.nixlore.dev>
References: <378560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378560/commits/e40644631c9e3174d42f22153f826bc26df2816b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dependency-track/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/dependency-track/package.nix b/pkgs/by-name/de/dependency-track/package.nix
index 579fb99badf0..26b090e0672b 100644
--- a/pkgs/by-name/de/dependency-track/package.nix
+++ b/pkgs/by-name/de/dependency-track/package.nix
@@ -12,7 +12,7 @@
   nixosTests,
 }:
 let
-  version = "4.12.2";
+  version = "4.12.4";
 
   frontend = buildNpmPackage {
     pname = "dependency-track-frontend";
@@ -45,7 +45,7 @@ maven.buildMavenPackage rec {
     owner = "DependencyTrack";
     repo = "dependency-track";
     rev = version;
-    hash = "sha256-wn4HnOFhV02oq66LwBIOVzU+ehXemCuzOWcDASG/47c=";
+    hash = "sha256-rVIEUvgzx5MEHFxVXCLeprRYwNSQurNIOMhqvj1C7rQ=";
   };
 
   patches = [
@@ -60,7 +60,7 @@ maven.buildMavenPackage rec {
   '';
 
   mvnJdk = jre_headless;
-  mvnHash = "sha256-x1/b8LoXyGxCQiu7QB60XSpiufTk/y4492mOraFnRKY=";
+  mvnHash = "sha256-Hwr97IFw1UC3QXEC4V4gh58KO7GRbwrMiJEiIMiSvQY=";
   manualMvnArtifacts = [ "com.coderplus.maven.plugins:copy-rename-maven-plugin:1.0.1" ];
   buildOffline = true;
 
