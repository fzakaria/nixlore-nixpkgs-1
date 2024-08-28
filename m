From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yams: 0.7.3 -> 0.69
Date: Wed, 28 Aug 2024 21:57:15 +0000
Message-ID: <338038.patch.03bb7c90b598@nixpkgs.nixlore.dev>
In-Reply-To: <338038@nixpkgs.nixlore.dev>
References: <338038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338038/commits/03bb7c90b59867f6c8ae072ddcc4abcc1caeeb19
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/yams/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/yams/default.nix b/pkgs/applications/audio/yams/default.nix
index e4afe4ad2729..444da7857134 100644
--- a/pkgs/applications/audio/yams/default.nix
+++ b/pkgs/applications/audio/yams/default.nix
@@ -2,13 +2,13 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "yams";
-  version = "0.7.3";
+  version = "0.69";
 
   src = fetchFromGitHub {
     owner = "Berulacks";
     repo = "yams";
-    rev = version;
-    sha256 = "1zkhcys9i0s6jkaz24an690rvnkv1r84jxpaa84sf46abi59ijh8";
+    rev = "refs/tags/${version}";
+    sha256 = "sha256-LjT5BizDFL1gFHCdaDU2eIeyxEIsMzEL0emdjxadTdc=";
   };
 
   propagatedBuildInputs = with python3Packages; [
