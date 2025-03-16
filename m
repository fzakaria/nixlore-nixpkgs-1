From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] schemaspy: 6.2.4 -> 7.0.2
Date: Sun, 16 Mar 2025 12:31:19 +0000
Message-ID: <390375.patch.6c5d017b5faa@nixpkgs.nixlore.dev>
In-Reply-To: <390375@nixpkgs.nixlore.dev>
References: <390375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390375/commits/6c5d017b5faa7d9bd21f88137342d4d66e4c5ee4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/schemaspy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/schemaspy/package.nix b/pkgs/by-name/sc/schemaspy/package.nix
index bb5cfddfd261..2a8922758043 100644
--- a/pkgs/by-name/sc/schemaspy/package.nix
+++ b/pkgs/by-name/sc/schemaspy/package.nix
@@ -10,17 +10,17 @@
 
 maven.buildMavenPackage rec {
   pname = "schemaspy";
-  version = "6.2.4";
+  version = "7.0.2";
 
   src = fetchFromGitHub {
     owner = "schemaspy";
     repo = "schemaspy";
     tag = "v${version}";
-    hash = "sha256-yEqhLpGrJ4hki8o+u+bigVXv+3YvEb8TvHDTYsEl8z4=";
+    hash = "sha256-X85Yv6yx1Hpl3vNDHtv6u38Err668dkAx1lqpoGnALg=";
   };
 
   mvnParameters = "-Dmaven.test.skip=true -Dmaven.buildNumber.skip=true";
-  mvnHash = "sha256-LCPRiY/DDSUnLGnaFUS9PPKnh3TmSyAOqKfEKRLRjpg=";
+  mvnHash = "sha256-sCVWNzh8m3KvJyYzE2Mn+gbJTSt1/yX44dE4s7HkygU=";
 
   nativeBuildInputs = [
     makeWrapper
