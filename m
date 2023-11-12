From: "Kai Norman Clasen" <k.clasen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbeaver: 22.2.2 -> 23.2.4
Date: Sun, 12 Nov 2023 12:30:51 +0000
Message-ID: <267045.patch.c01e9176ef88@nixpkgs.nixlore.dev>
In-Reply-To: <267045@nixpkgs.nixlore.dev>
References: <267045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267045/commits/c01e9176ef88b8d253c21309449d707e95797805
X-GitHub-Login: kai-tub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://dbeaver.io/2023/11/05/dbeaver-23-2-4/
---
 pkgs/applications/misc/dbeaver/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/dbeaver/default.nix b/pkgs/applications/misc/dbeaver/default.nix
index bd4504611758..bdfd89323d65 100644
--- a/pkgs/applications/misc/dbeaver/default.nix
+++ b/pkgs/applications/misc/dbeaver/default.nix
@@ -25,16 +25,16 @@ let
 in
 mavenJdk17.buildMavenPackage rec {
   pname = "dbeaver";
-  version = "22.2.2"; # When updating also update mvnHash
+  version = "23.2.4"; # When updating also update mvnHash
 
   src = fetchFromGitHub {
     owner = "dbeaver";
     repo = "dbeaver";
     rev = version;
-    hash = "sha256-TUdtrhQ1JzqZx+QNauNA1P/+WDSSeOGIgGX3SdS0JTI=";
+    hash = "sha256-0sGyDsPOSRvbUnuL87pIYhgktFIhBveUMWGrtQdmeIg=";
   };
 
-  mvnHash = "sha256-ERZYDsPxp1YXteSmunFIgTGZUYqjZJhqrNytLnIUNBQ=";
+  mvnHash = "sha256-hjk8/yb3Sf73v6zFoeQukVecHGpXruXM5WFPBoRDAt4=";
   mvnParameters = "-P desktop,all-platforms";
 
   nativeBuildInputs = [
