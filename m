From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mattermost-desktop: 5.10.2 -> 5.11.0-mas.1
Date: Sun, 09 Feb 2025 20:18:07 +0000
Message-ID: <380715.patch.7a82cf8d7c06@nixpkgs.nixlore.dev>
In-Reply-To: <380715@nixpkgs.nixlore.dev>
References: <380715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380715/commits/7a82cf8d7c067f4428f8e53acdb28fb8691c4200
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mattermost-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mattermost-desktop/package.nix b/pkgs/by-name/ma/mattermost-desktop/package.nix
index 8dc369dd08b9..6f2a314ec7cc 100644
--- a/pkgs/by-name/ma/mattermost-desktop/package.nix
+++ b/pkgs/by-name/ma/mattermost-desktop/package.nix
@@ -15,16 +15,16 @@ in
 
 buildNpmPackage rec {
   pname = "mattermost-desktop";
-  version = "5.10.2";
+  version = "5.11.0-mas.1";
 
   src = fetchFromGitHub {
     owner = "mattermost";
     repo = "desktop";
     tag = "v${version}";
-    hash = "sha256-LHjVmrsOdk8vfsqvNEWkzpusm6jbz3SOb3bEaIb7rb4=";
+    hash = "sha256-0mFbI+cqJ2AsuCq/nYveatRTyS3ex4YE0OMjWkZcGQc=";
   };
 
-  npmDepsHash = "sha256-LAbqsMdMmmHGgvg2ilz6neQxMOK3jtCKt8K0M8BWifs=";
+  npmDepsHash = "sha256-HggJtYq7MD11LE3bgOI+MZ4pk+eS85UuLuYmr/KbIoM=";
   npmBuildScript = "build-prod";
   makeCacheWritable = true;
 
