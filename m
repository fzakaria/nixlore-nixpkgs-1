From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] python313Packages.tzlocal: 5.3 -> 5.3.1
Date: Thu, 13 Mar 2025 18:13:09 +0000
Message-ID: <389579.patch.c83260dfa40f@nixpkgs.nixlore.dev>
In-Reply-To: <389579@nixpkgs.nixlore.dev>
References: <389579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389579/commits/c83260dfa40f777bc1d5b1a06c938c912ea39b9d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/regebro/tzlocal/blob/5.3.1/CHANGES.txt
---
 pkgs/development/python-modules/tzlocal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tzlocal/default.nix b/pkgs/development/python-modules/tzlocal/default.nix
index 427d31ccbcb7..6f100cfb5a7a 100644
--- a/pkgs/development/python-modules/tzlocal/default.nix
+++ b/pkgs/development/python-modules/tzlocal/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "tzlocal";
-  version = "5.3"; # version needs to be compatible with APScheduler
+  version = "5.3.1"; # version needs to be compatible with APScheduler
 
   disabled = pythonOlder "3.8";
 
@@ -19,7 +19,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-L6+/wH6di0mt4Y+JjWvNN66IzjrWSGhCouTwOvaDI9I=";
+    hash = "sha256-zO/8ft7O/qH1lVQdvW6ZDLHqPRm/AbKAnzYqA915If0=";
   };
 
   nativeBuildInputs = [ setuptools ];
