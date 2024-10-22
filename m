From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] python312Packages.aioswitcher: 4.1.0 -> 4.3.0
Date: Tue, 22 Oct 2024 00:13:22 +0000
Message-ID: <350376.patch.be22dfdf5d11@nixpkgs.nixlore.dev>
In-Reply-To: <350376@nixpkgs.nixlore.dev>
References: <350376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350376/commits/be22dfdf5d11d82c7cf5f650cabfec4393991864
X-GitHub-Login: keatonhasse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TomerFi/aioswitcher/compare/refs/tags/4.1.0...4.3.0

Changelog: https://github.com/TomerFi/aioswitcher/releases/tag/4.3.0
---
 pkgs/development/python-modules/aioswitcher/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioswitcher/default.nix b/pkgs/development/python-modules/aioswitcher/default.nix
index e6dd777a466e..e2c08fc5ba7c 100644
--- a/pkgs/development/python-modules/aioswitcher/default.nix
+++ b/pkgs/development/python-modules/aioswitcher/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "aioswitcher";
-  version = "4.1.0";
+  version = "4.3.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "TomerFi";
     repo = "aioswitcher";
     rev = "refs/tags/${version}";
-    hash = "sha256-iWEmKyg20qCww/Q+HjOj4Owp26xgY1kXQHVkmxFPfr4=";
+    hash = "sha256-NQm3mKjXsv+0xFuRY3w7f4RmMhOjdb8wGVYcXoto8ZE=";
   };
 
   __darwinAllowLocalNetworking = true;
