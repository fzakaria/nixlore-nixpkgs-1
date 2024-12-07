From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.go2rtc-client: 0.1.1 -> 0.1.2
Date: Sat, 07 Dec 2024 00:03:03 +0000
Message-ID: <362623.patch.2a75ecc52b6b@nixpkgs.nixlore.dev>
In-Reply-To: <362623@nixpkgs.nixlore.dev>
References: <362623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362623/commits/2a75ecc52b6b01077b125b407d39262c5d4fad80
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/python-go2rtc-client/compare/refs/tags/0.1.1...0.1.2

Changelog: https://github.com/home-assistant-libs/python-go2rtc-client/releases/tag/0.1.2
---
 pkgs/development/python-modules/go2rtc-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/go2rtc-client/default.nix b/pkgs/development/python-modules/go2rtc-client/default.nix
index bb332d1cc1b8..5f62571343b0 100644
--- a/pkgs/development/python-modules/go2rtc-client/default.nix
+++ b/pkgs/development/python-modules/go2rtc-client/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "go2rtc-client";
-  version = "0.1.1";
+  version = "0.1.2";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "home-assistant-libs";
     repo = "python-go2rtc-client";
     rev = "refs/tags/${version}";
-    hash = "sha256-EVdkSipRAvI4sKOBjLlKnHpi3soMWap/T0O9W4zveco=";
+    hash = "sha256-t4ewL4YvxdeDBBKDYapvDUK/Mt6zQ/hhOpVtW3dlmSg=";
   };
 
   postPatch = ''
