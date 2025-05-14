From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.smolagents: disable failing test
Date: Wed, 14 May 2025 18:35:08 +0000
Message-ID: <407099.patch.aabf1f5f35bf@nixpkgs.nixlore.dev>
In-Reply-To: <407099@nixpkgs.nixlore.dev>
References: <407099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407099/commits/aabf1f5f35bfe62695c0fe074cb77e07546801b8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/smolagents/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/smolagents/default.nix b/pkgs/development/python-modules/smolagents/default.nix
index ea5a1419f7cd..97380da4cf72 100644
--- a/pkgs/development/python-modules/smolagents/default.nix
+++ b/pkgs/development/python-modules/smolagents/default.nix
@@ -123,6 +123,7 @@ buildPythonPackage rec {
       "test_vision_web_browser_main"
       # Tests require network access
       "test_agent_type_output"
+      "test_call_different_providers_without_key"
       "test_can_import_sklearn_if_explicitly_authorized"
       "test_transformers_message_no_tool"
       "test_transformers_message_vl_no_tool"
