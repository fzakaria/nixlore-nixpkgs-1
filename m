From: "lachrymaLF" <lachrymalfutura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onedrivegui: 1.1.0 -> 1.1.1a
Date: Thu, 31 Oct 2024 16:16:18 +0000
Message-ID: <352653.patch.a1f559204f5f@nixpkgs.nixlore.dev>
In-Reply-To: <352653@nixpkgs.nixlore.dev>
References: <352653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352653/commits/a1f559204f5fea01167a9a0bb2e9afaad8e52d1b
X-GitHub-Login: lachrymaLF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onedrivegui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/on/onedrivegui/package.nix b/pkgs/by-name/on/onedrivegui/package.nix
index 76dac0203c20..c11a24daddff 100644
--- a/pkgs/by-name/on/onedrivegui/package.nix
+++ b/pkgs/by-name/on/onedrivegui/package.nix
@@ -10,7 +10,7 @@
 }:
 
 let
-  version = "1.1.0";
+  version = "1.1.1a";
 
   setupPy = writeText "setup.py" ''
     from setuptools import setup
@@ -32,7 +32,7 @@ python3Packages.buildPythonApplication rec {
     owner = "bpozdena";
     repo = "OneDriveGUI";
     rev = "v${version}";
-    hash = "sha256-d5NAcT3x9R/2DVQKZsw4GH63nTlVFsvkWwMrb42s18s=";
+    hash = "sha256-pcY1JOi74pePvkIMRuHv5mlE4F68NzuBLJTCtgjUFRw=";
   };
 
   nativeBuildInputs = [
