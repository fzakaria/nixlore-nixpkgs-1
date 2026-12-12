From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.swh-core: 5.1.0 -> 5.1.2
Date: Sat, 12 Dec 2026 12:14:08 +0000
Message-ID: <601303.patch.ebf6221be3d3@nixpkgs.nixlore.dev>
In-Reply-To: <601303@nixpkgs.nixlore.dev>
References: <601303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601303/commits/ebf6221be3d335829fb2439b6450dc23e4c5e99d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swh-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/swh-core/default.nix b/pkgs/development/python-modules/swh-core/default.nix
index 5a07173c6815..ce6ee97d8682 100644
--- a/pkgs/development/python-modules/swh-core/default.nix
+++ b/pkgs/development/python-modules/swh-core/default.nix
@@ -52,7 +52,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "swh-core";
-  version = "5.1.0";
+  version = "5.1.2";
   pyproject = true;
 
   src = fetchFromGitLab {
@@ -61,7 +61,7 @@ buildPythonPackage (finalAttrs: {
     owner = "devel";
     repo = "swh-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HcfP6Lpg1ZqDITf6V1JUtBNauyus7yv9rcBD+xgmNO4=";
+    hash = "sha256-Gpp3EU2fM6a5kB/LZ6yBTwZ9qticWlsVqydkmWJEI8U=";
   };
 
   build-system = [
