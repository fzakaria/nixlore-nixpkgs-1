From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.json-repair: add changelog to meta
Date: Sun, 11 Aug 2024 18:57:56 +0000
Message-ID: <333969.patch.5779f247c8d0@nixpkgs.nixlore.dev>
In-Reply-To: <333969@nixpkgs.nixlore.dev>
References: <333969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333969/commits/5779f247c8d0e9e32b7dd3a702a6966355999417
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update description
---
 pkgs/development/python-modules/json-repair/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/json-repair/default.nix b/pkgs/development/python-modules/json-repair/default.nix
index dd535e4cbdd8..1a7ef06797b9 100644
--- a/pkgs/development/python-modules/json-repair/default.nix
+++ b/pkgs/development/python-modules/json-repair/default.nix
@@ -27,8 +27,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "json_repair" ];
 
   meta = with lib; {
+    description = "Module to repair invalid JSON, commonly used to parse the output of LLMs";
     homepage = "https://github.com/mangiucugna/json_repair/";
-    description = "repair invalid JSON, commonly used to parse the output of LLMs";
+    changelog = "https://github.com/mangiucugna/json_repair/releases/tag/${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ greg ];
   };
