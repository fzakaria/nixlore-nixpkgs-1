From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] python313Packages.llama-cloud-services: 0.6.41 -> 0.6.46
Date: Sat, 05 Jul 2025 09:05:26 +0000
Message-ID: <422665.patch.37e9fb609ae7@nixpkgs.nixlore.dev>
In-Reply-To: <422665@nixpkgs.nixlore.dev>
References: <422665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422665/commits/37e9fb609ae7edf8dc147d224ad0689e02313c4a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/run-llama/llama_cloud_services/compare/refs/tags/v0.6.41...refs/tags/v0.6.46

Changelog: https://github.com/run-llama/llama_cloud_services/releases/tag/v0.6.46
---
 .../python-modules/llama-cloud-services/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-cloud-services/default.nix b/pkgs/development/python-modules/llama-cloud-services/default.nix
index 4ac8dd594d5e..4314adb729dc 100644
--- a/pkgs/development/python-modules/llama-cloud-services/default.nix
+++ b/pkgs/development/python-modules/llama-cloud-services/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "llama-cloud-services";
-  version = "0.6.41";
+  version = "0.6.46";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "run-llama";
     repo = "llama_cloud_services";
     tag = "v${version}";
-    hash = "sha256-TNcBUW0pJa6WoK7rNGHitm9xbdie4JV/ZmOc169/XzY=";
+    hash = "sha256-GRMoRRmAvtcaNFyPHEbiuCohmYji1j9shlPbriJqfIM=";
   };
 
   pythonRelaxDeps = [ "llama-cloud" ];
