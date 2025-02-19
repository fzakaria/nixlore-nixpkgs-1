From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.prometheus-api-client: 0.5.6 -> 0.5.7
Date: Wed, 19 Feb 2025 10:32:34 +0000
Message-ID: <383330.patch.41f3fbb18ee5@nixpkgs.nixlore.dev>
In-Reply-To: <383330@nixpkgs.nixlore.dev>
References: <383330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383330/commits/41f3fbb18ee5b75ed3831fe4327daaf6462e0d7f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/4n4nd/prometheus-api-client-python/compare/refs/tags/v0.5.6...v0.5.7

Changelog: https://github.com/4n4nd/prometheus-api-client-python/blob/v0.5.7/CHANGELOG.md
---
 .../python-modules/prometheus-api-client/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/prometheus-api-client/default.nix b/pkgs/development/python-modules/prometheus-api-client/default.nix
index 93cf3ed6f1b3..f97c8001ef11 100644
--- a/pkgs/development/python-modules/prometheus-api-client/default.nix
+++ b/pkgs/development/python-modules/prometheus-api-client/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "prometheus-api-client";
-  version = "0.5.6";
+  version = "0.5.7";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "4n4nd";
     repo = "prometheus-api-client-python";
     tag = "v${version}";
-    hash = "sha256-0vnG0m+RV2Z9GIMJ/R0edjcjyPH1OvB8zERCMeyRuRg=";
+    hash = "sha256-XmsBEGerEA7kEigkVpDYpe1UfEKvEzV/0uY3sffRC7s=";
   };
 
   propagatedBuildInputs = [
