From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/61] python313Packages.aioshelly: 12.4.2 -> 13.1.0
Date: Sun, 02 Mar 2025 20:03:32 +0000
Message-ID: <386461.patch.2be582a1f3de@nixpkgs.nixlore.dev>
In-Reply-To: <386461@nixpkgs.nixlore.dev>
References: <386461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386461/commits/2be582a1f3deec6e98d66d7b9dbd728787708c1e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/aioshelly/compare/refs/tags/12.4.2...13.1.0

Changelog: https://github.com/home-assistant-libs/aioshelly/releases/tag/13.0.0
           https://github.com/home-assistant-libs/aioshelly/releases/tag/13.1.0
---
 pkgs/development/python-modules/aioshelly/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioshelly/default.nix b/pkgs/development/python-modules/aioshelly/default.nix
index cf635121e312..4dc4e14023dd 100644
--- a/pkgs/development/python-modules/aioshelly/default.nix
+++ b/pkgs/development/python-modules/aioshelly/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "aioshelly";
-  version = "12.4.2";
+  version = "13.1.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "home-assistant-libs";
     repo = "aioshelly";
     tag = version;
-    hash = "sha256-QwO1Vi69rj4tCSSkp/j3vtdV6zpgkgM33waDw7ZjApw=";
+    hash = "sha256-Wh4kwyNi0ql0plymkE6XM54SQug9BRvXcI0oEMI2ajA=";
   };
 
   build-system = [ setuptools ];
