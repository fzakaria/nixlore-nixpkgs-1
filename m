From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] certificate-ripper: 2.4.0 -> 2.4.1
Date: Fri, 07 Mar 2025 23:43:08 +0000
Message-ID: <388081.patch.6463959cb772@nixpkgs.nixlore.dev>
In-Reply-To: <388081@nixpkgs.nixlore.dev>
References: <388081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388081/commits/6463959cb77228a5177bdfcf63ae34f7838e4bad
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/certificate-ripper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ce/certificate-ripper/package.nix b/pkgs/by-name/ce/certificate-ripper/package.nix
index 00b2bcfb7675..97e43c693096 100644
--- a/pkgs/by-name/ce/certificate-ripper/package.nix
+++ b/pkgs/by-name/ce/certificate-ripper/package.nix
@@ -7,7 +7,7 @@
 
 let
   pname = "certificate-ripper";
-  version = "2.4.0";
+  version = "2.4.1";
 
   jar = maven.buildMavenPackage {
     pname = "${pname}-jar";
@@ -17,7 +17,7 @@ let
       owner = "Hakky54";
       repo = "certificate-ripper";
       tag = version;
-      hash = "sha256-2EXALTGeGkHne335B1R42VrA5vMCMkFF5FBatAfO9Tc=";
+      hash = "sha256-qQ5BHH+DT1sGNDGzSbclqc6+byBxyP16qvm3k9E/Yks=";
     };
 
     patches = [
@@ -25,7 +25,7 @@ let
       ./fix-test-temp-dir-path.patch
     ];
 
-    mvnHash = "sha256-Nv/V2+QPSPMxkDcUh6gJrI6aSi+9O+brxpOZg/JPGxI=";
+    mvnHash = "sha256-G2+Z1JyxTzCZzWjB8MQH1T9kwHjtRPag+bmzGXpQXw4=";
 
     mvnParameters =
       let
