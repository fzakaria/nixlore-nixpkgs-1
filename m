From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-cloud: 2.20.0 -> 2.21.0
Date: Sat, 21 Nov 2026 06:30:01 +0000
Message-ID: <591185.patch.cef0180f3273@nixpkgs.nixlore.dev>
In-Reply-To: <591185@nixpkgs.nixlore.dev>
References: <591185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591185/commits/cef0180f3273391651d625c91f870c1794399ac3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llama-cloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-cloud/default.nix b/pkgs/development/python-modules/llama-cloud/default.nix
index 4dd3109ffb39..b03eae47d9a5 100644
--- a/pkgs/development/python-modules/llama-cloud/default.nix
+++ b/pkgs/development/python-modules/llama-cloud/default.nix
@@ -25,13 +25,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "llama-cloud";
-  version = "2.20.0";
+  version = "2.21.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_cloud";
     inherit (finalAttrs) version;
-    hash = "sha256-injbKXZKUMDvcph5YIBlSd8waJKhm7T2681cBI8iwYY=";
+    hash = "sha256-jBurojYlbbWK9Swy8xh4mFS/9wTkC0rneBAXvBQxD04=";
   };
 
   postPatch = ''
