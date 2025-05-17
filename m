From: "Clement Roblot" <clement.roblot@martobre.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.todoist-api-python: 2.1.7 -> 3.1.0
Date: Sat, 17 May 2025 09:40:42 +0000
Message-ID: <407865.patch.f809761978b3@nixpkgs.nixlore.dev>
In-Reply-To: <407865@nixpkgs.nixlore.dev>
References: <407865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407865/commits/f809761978b300c29e6bb0028f2a4d56918511e0
X-GitHub-Login: clement-roblot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/todoist-api-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/todoist-api-python/default.nix b/pkgs/development/python-modules/todoist-api-python/default.nix
index dcb621032cad..5ab56b75f3ec 100644
--- a/pkgs/development/python-modules/todoist-api-python/default.nix
+++ b/pkgs/development/python-modules/todoist-api-python/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "todoist-api-python";
-  version = "2.1.7";
+  version = "3.1.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "Doist";
     repo = "todoist-api-python";
     tag = "v${version}";
-    hash = "sha256-qOb9qAwjQ0MqR+mdNEkt7W8SiBhZ8gRf01TsHDkLPS4=";
+    hash = "sha256-zDbU+lmr8k5E4q+WrPMiKi+OPfVqKhTXk06UQgLMNs4=";
   };
 
   build-system = [ poetry-core ];
