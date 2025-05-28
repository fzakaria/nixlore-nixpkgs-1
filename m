From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.smolagents: 1.16.1 -> 1.17.0
Date: Wed, 28 May 2025 07:19:12 +0000
Message-ID: <411664.patch.7c153efd1f98@nixpkgs.nixlore.dev>
In-Reply-To: <411664@nixpkgs.nixlore.dev>
References: <411664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411664/commits/7c153efd1f98e2e1c06d74bf114c77df3cc34e5d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/smolagents/compare/refs/tags/v1.16.1...refs/tags/v1.17.0

Changelog: https://github.com/huggingface/smolagents/releases/tag/v1.17.0
---
 pkgs/development/python-modules/smolagents/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/smolagents/default.nix b/pkgs/development/python-modules/smolagents/default.nix
index f89b1a595f62..8da324604d45 100644
--- a/pkgs/development/python-modules/smolagents/default.nix
+++ b/pkgs/development/python-modules/smolagents/default.nix
@@ -34,14 +34,14 @@
 
 buildPythonPackage rec {
   pname = "smolagents";
-  version = "1.16.1";
+  version = "1.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "smolagents";
     tag = "v${version}";
-    hash = "sha256-4G55fASE8D4UfqO7/j+2VjqdQ8FxFPLkYO2pl5sSlxw=";
+    hash = "sha256-BMyLN8eNGBhywpN/EEE8hFf4Wb5EDpZvqBbX0ojRYec=";
   };
 
   build-system = [ setuptools ];
