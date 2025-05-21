From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python312Packages.llama-cloud-services: 0.6.22 -> 0.6.23
Date: Wed, 21 May 2025 11:55:50 +0000
Message-ID: <409386.patch.cd0b2dfde9ca@nixpkgs.nixlore.dev>
In-Reply-To: <409386@nixpkgs.nixlore.dev>
References: <409386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409386/commits/cd0b2dfde9ca1a3b49b58379aade1226fad5d30b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/run-llama/llama_cloud_services/compare/refs/tags/v0.6.22...refs/tags/v0.6.23

Changelog: https://github.com/run-llama/llama_cloud_services/releases/tag/v0.6.23
---
 .../python-modules/llama-cloud-services/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-cloud-services/default.nix b/pkgs/development/python-modules/llama-cloud-services/default.nix
index ece413d0f18a..d6f8eb464e93 100644
--- a/pkgs/development/python-modules/llama-cloud-services/default.nix
+++ b/pkgs/development/python-modules/llama-cloud-services/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "llama-cloud-services";
-  version = "0.6.22";
+  version = "0.6.23";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "run-llama";
     repo = "llama_cloud_services";
     tag = "v${version}";
-    hash = "sha256-o2nSiMj/vQq4xWV0lgL3LUdlQg+3EzrhASfd0NILMfA=";
+    hash = "sha256-G1qjm7GpSZDgGWys+toXiQoRJHIQUcwG6+0JK8k3XfE=";
   };
 
   pythonRelaxDeps = [ "llama-cloud" ];
