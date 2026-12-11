From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openai-agents: 0.26.1 -> 0.27.0
Date: Fri, 11 Dec 2026 17:42:04 +0000
Message-ID: <600930.patch.f4a75355e9b5@nixpkgs.nixlore.dev>
In-Reply-To: <600930@nixpkgs.nixlore.dev>
References: <600930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600930/commits/f4a75355e9b56c655cff94e4e081062dc573b6cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openai-agents/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openai-agents/default.nix b/pkgs/development/python-modules/openai-agents/default.nix
index 99ad9989bda4..7e00b7fe0b41 100644
--- a/pkgs/development/python-modules/openai-agents/default.nix
+++ b/pkgs/development/python-modules/openai-agents/default.nix
@@ -42,13 +42,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openai-agents";
-  version = "0.26.1";
+  version = "0.27.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "openai_agents";
-    hash = "sha256-Krt/nq0A88oD2tFskTZbplMlKnLvrJjNC639rNLJSjU=";
+    hash = "sha256-AVbNso82Owl7E/yXUyMybTn6FcEDDHtdD70BQN8YnsM=";
   };
 
   pythonRelaxDeps = [
