From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix invalid pythonImportsCheck attributes
Date: Sun, 19 Jan 2025 01:02:54 +0000
Message-ID: <374927.patch.3874ac0f2df3@nixpkgs.nixlore.dev>
In-Reply-To: <374927@nixpkgs.nixlore.dev>
References: <374927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374927/commits/3874ac0f2df33c33613ba6db8e35190af0e991b8
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llm-cmd/default.nix    | 2 +-
 pkgs/development/python-modules/llm-ollama/default.nix | 2 +-
 pkgs/development/python-modules/sqlcipher3/default.nix | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/llm-cmd/default.nix b/pkgs/development/python-modules/llm-cmd/default.nix
index e4f9335dd1d2..e9a71c8cfed7 100644
--- a/pkgs/development/python-modules/llm-cmd/default.nix
+++ b/pkgs/development/python-modules/llm-cmd/default.nix
@@ -41,7 +41,7 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pythonImportCheck = [
+  pythonImportsCheck = [
     "llm_cmd"
   ];
 
diff --git a/pkgs/development/python-modules/llm-ollama/default.nix b/pkgs/development/python-modules/llm-ollama/default.nix
index 23760ce6f9d9..fc6ffa59fdbf 100644
--- a/pkgs/development/python-modules/llm-ollama/default.nix
+++ b/pkgs/development/python-modules/llm-ollama/default.nix
@@ -52,7 +52,7 @@ buildPythonPackage rec {
     "test_registered_models_when_ollama_is_down"
   ];
 
-  pythonImportCheck = [
+  pythonImportsCheck = [
     "llm_ollama"
   ];
 
diff --git a/pkgs/development/python-modules/sqlcipher3/default.nix b/pkgs/development/python-modules/sqlcipher3/default.nix
index cf91ac2872c4..5286d78f7cd3 100644
--- a/pkgs/development/python-modules/sqlcipher3/default.nix
+++ b/pkgs/development/python-modules/sqlcipher3/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage {
     openssl
   ];
 
-  pythonImportChecks = [
+  pythonImportsCheck = [
     "sqlcipher3"
   ];
 
