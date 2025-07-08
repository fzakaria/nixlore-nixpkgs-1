From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aioamazondevices: 3.2.3 -> 3.2.8
Date: Tue, 08 Jul 2025 06:37:32 +0000
Message-ID: <423416.patch.7c0f6efda29b@nixpkgs.nixlore.dev>
In-Reply-To: <423416@nixpkgs.nixlore.dev>
References: <423416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423416/commits/7c0f6efda29b9814f1d5c37644627089a088e649
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/chemelli74/aioamazondevices/compare/refs/tags/v3.2.3...refs/tags/v3.2.8

Changelog: https://github.com/chemelli74/aioamazondevices/blob/v3.2.8/CHANGELOG.md
---
 pkgs/development/python-modules/aioamazondevices/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioamazondevices/default.nix b/pkgs/development/python-modules/aioamazondevices/default.nix
index dbe47de507ab..5f1ffa100d19 100644
--- a/pkgs/development/python-modules/aioamazondevices/default.nix
+++ b/pkgs/development/python-modules/aioamazondevices/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "aioamazondevices";
-  version = "3.2.3";
+  version = "3.2.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chemelli74";
     repo = "aioamazondevices";
     tag = "v${version}";
-    hash = "sha256-TpsRYL608hAcFhqBwqsstFUdq0BLlNjD9YdGeio8BNs=";
+    hash = "sha256-SmeHzcSwG43quJn95mHun9aRodUNgeJolvDTLRnGXD0=";
   };
 
   build-system = [ poetry-core ];
