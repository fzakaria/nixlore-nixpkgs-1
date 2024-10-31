From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.aiohomekit: 3.2.4 -> 3.2.5
Date: Thu, 31 Oct 2024 22:48:51 +0000
Message-ID: <352735.patch.a7eb4fd458f7@nixpkgs.nixlore.dev>
In-Reply-To: <352735@nixpkgs.nixlore.dev>
References: <352735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352735/commits/a7eb4fd458f78b15ffa1d3666e6cd3a925616711
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Jc2k/aiohomekit/compare/refs/tags/3.2.4...3.2.5

Changelog: https://github.com/Jc2k/aiohomekit/releases/tag/3.2.5
---
 pkgs/development/python-modules/aiohomekit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohomekit/default.nix b/pkgs/development/python-modules/aiohomekit/default.nix
index eb6524e1d2fb..8284a2e2c2ad 100644
--- a/pkgs/development/python-modules/aiohomekit/default.nix
+++ b/pkgs/development/python-modules/aiohomekit/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "aiohomekit";
-  version = "3.2.4";
+  version = "3.2.5";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -30,7 +30,7 @@ buildPythonPackage rec {
     owner = "Jc2k";
     repo = "aiohomekit";
     rev = "refs/tags/${version}";
-    hash = "sha256-9TvpdsWmNXz7UAh0BCgjdRWLKCP2FdE8TIjvyDXydLU=";
+    hash = "sha256-CGhZKYIQdmlbox8I3ADn/zONdONFQRnWjM7dD8h/Ijo=";
   };
 
   build-system = [ poetry-core ];
