From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.openllm-core: 0.4.22 -> 0.4.29
Date: Sun, 26 Nov 2023 08:40:46 +0000
Message-ID: <270062.patch.64503bd498a9@nixpkgs.nixlore.dev>
In-Reply-To: <270062@nixpkgs.nixlore.dev>
References: <270062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270062/commits/64503bd498a9c9cb6a4f897e6d4b24dccffa920d
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bentoml/OpenLLM/compare/refs/tags/v0.4.22...v0.4.29

Changelog: https://github.com/bentoml/OpenLLM/blob/refs/tags/v0.4.29/CHANGELOG.md
---
 pkgs/development/python-modules/openllm-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openllm-core/default.nix b/pkgs/development/python-modules/openllm-core/default.nix
index ab39bf6c11b9..6063ed0c5fcc 100644
--- a/pkgs/development/python-modules/openllm-core/default.nix
+++ b/pkgs/development/python-modules/openllm-core/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage rec {
   pname = "openllm-core";
-  version = "0.4.22";
+  version = "0.4.29";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     owner = "bentoml";
     repo = "OpenLLM";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Hgwc4rneY0d7KZHuBIWRpndLksts5DTvaYuwZOO4sdI=";
+    hash = "sha256-LJLNYl3iecmYJcfKkfUUEOszRdny7sGnhDdw5GlHacY=";
   };
 
   sourceRoot = "source/openllm-core";
