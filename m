From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openai-agents: 0.26.1 -> 0.27.0
Date: Sat, 12 Dec 2026 12:22:51 +0000
Message-ID: <601310.patch.67e64eb04426@nixpkgs.nixlore.dev>
In-Reply-To: <601310@nixpkgs.nixlore.dev>
References: <601310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601310/commits/67e64eb04426ef75f8c81b0c07070a5ca211dffa
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/openai/openai-agents-python/releases/tag/v0.27.0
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
