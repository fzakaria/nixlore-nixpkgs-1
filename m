From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.reolink-aio: 0.9.8 -> 0.9.9
Date: Thu, 19 Sep 2024 20:40:13 +0000
Message-ID: <343117.patch.51a47282bad6@nixpkgs.nixlore.dev>
In-Reply-To: <343117@nixpkgs.nixlore.dev>
References: <343117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343117/commits/51a47282bad6227f30a3da32fcc6fd7a3c6f49b3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: starkillerOG/reolink_aio@refs/tags/0.9.8...0.9.9

Changelog: https://github.com/starkillerOG/reolink_aio/releases/tag/0.9.9
---
 pkgs/development/python-modules/reolink-aio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reolink-aio/default.nix b/pkgs/development/python-modules/reolink-aio/default.nix
index b63d38f887f2..4e236beb99d7 100644
--- a/pkgs/development/python-modules/reolink-aio/default.nix
+++ b/pkgs/development/python-modules/reolink-aio/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   version = "0.9.9";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
+  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "starkillerOG";
@@ -42,7 +42,7 @@ buildPythonPackage rec {
     description = "Module to interact with the Reolink IP camera API";
     homepage = "https://github.com/starkillerOG/reolink_aio";
     changelog = "https://github.com/starkillerOG/reolink_aio/releases/tag/${version}";
-    license = with licenses; [ mit ];
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
 }
