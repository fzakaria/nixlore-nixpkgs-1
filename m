From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-mistralai: 1.2.0 -> 1.2.1
Date: Sat, 12 Dec 2026 10:38:19 +0000
Message-ID: <601236.patch.c6ed0715f15b@nixpkgs.nixlore.dev>
In-Reply-To: <601236@nixpkgs.nixlore.dev>
References: <601236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601236/commits/c6ed0715f15b41f0a2a6f00a68cb894991dc7218
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-mistralai/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-mistralai/default.nix b/pkgs/development/python-modules/langchain-mistralai/default.nix
index f89935c43f16..9836466e00a3 100644
--- a/pkgs/development/python-modules/langchain-mistralai/default.nix
+++ b/pkgs/development/python-modules/langchain-mistralai/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain-mistralai";
-  version = "1.2.0";
+  version = "1.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-mistralai==${finalAttrs.version}";
-    hash = "sha256-eEmnkvqJSYR+jcnLOEc6ALsKK4uXdl70o7CmLyyUpW0=";
+    hash = "sha256-MWxhnxe99p1HFOgRGcqy9S5iy9EoVFAKE6juv8ICoiA=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/partners/mistralai";
