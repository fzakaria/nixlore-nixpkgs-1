From: "Jeffrey C. Ollie" <jeff@ocjtech.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] music-assistant: 2.10.15 -> 2.10.16
Date: Sat, 12 Dec 2026 16:32:02 +0000
Message-ID: <601418.patch.4abb45838fd5@nixpkgs.nixlore.dev>
In-Reply-To: <601418@nixpkgs.nixlore.dev>
References: <601418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601418/commits/4abb45838fd5ec2d5d99182296009dbc7dc3edd0
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/music-assistant/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index 2ce787ae70be..8c569580728e 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -82,14 +82,14 @@ assert
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "music-assistant";
-  version = "2.10.15";
+  version = "2.10.16";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "server";
     tag = finalAttrs.version;
-    hash = "sha256-qbF/zTb3GYAMmGb9jQ6EAvT4zbgVQsnR3qvh7ngIaaA=";
+    hash = "sha256-Xz9WqN4bT9Tv5ULIDfDkrZnI5AK3aqC8VRxFhw4Zh6A=";
   };
 
   patches = [
@@ -196,6 +196,8 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       librosa
       markdownify
       mashumaro
+      meteorjson
+      meteorjson-orjson
       modern-colorthief
       music-assistant-frontend
       music-assistant-models
