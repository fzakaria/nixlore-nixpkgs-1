From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python311Packages.alive-progress: 3.1.4 -> 3.1.5
Date: Sun, 28 Jan 2024 15:04:10 +0000
Message-ID: <284544.patch.cb8c805187ab@nixpkgs.nixlore.dev>
In-Reply-To: <284544@nixpkgs.nixlore.dev>
References: <284544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284544/commits/cb8c805187ab777851322e348aeeb72c7a47dc6d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rsalmei/alive-progress/compare/refs/tags/v3.1.4...v3.1.5

Changelog: https://github.com/rsalmei/alive-progress/blob/v3.1.5/CHANGELOG.md
---
 pkgs/development/python-modules/alive-progress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alive-progress/default.nix b/pkgs/development/python-modules/alive-progress/default.nix
index c7e2a17c9ed0..58ccedd26d6c 100644
--- a/pkgs/development/python-modules/alive-progress/default.nix
+++ b/pkgs/development/python-modules/alive-progress/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "alive-progress";
-  version = "3.1.4";
+  version = "3.1.5";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "rsalmei";
     repo = "alive-progress";
     rev = "refs/tags/v${version}";
-    hash = "sha256-27PgxQ9nw8p5hfaSf/jPYG7419o3i8B8R09o93szSOk=";
+    hash = "sha256-yJhl0QrMHET9ISDc/D5AEQ7dTJkmcV2SWqy/xmG18uY=";
   };
 
   nativeBuildInputs = [
