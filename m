From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.compressed-rtf: 1.0.6-unstable-2023-10-15 -> 1.0.7
Date: Sat, 29 Mar 2025 10:19:26 +0000
Message-ID: <394257.patch.25beac011dbf@nixpkgs.nixlore.dev>
In-Reply-To: <394257@nixpkgs.nixlore.dev>
References: <394257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394257/commits/25beac011dbfe47bbe2314f1616f1a9341c69ee3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/delimitry/compressed_rtf/compare/581400c1b4c69ab0d944cfb5ca82c32059bbcc96...1.0.7
---
 pkgs/development/python-modules/compressed-rtf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/compressed-rtf/default.nix b/pkgs/development/python-modules/compressed-rtf/default.nix
index 46ad11bfc1fc..acfdd2dae763 100644
--- a/pkgs/development/python-modules/compressed-rtf/default.nix
+++ b/pkgs/development/python-modules/compressed-rtf/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage {
   pname = "compressed-rtf";
-  version = "1.0.6-unstable-2023-10-15";
+  version = "1.0.7";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
