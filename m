From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pyswitchbot: 0.62.2 -> 0.64.1
Date: Fri, 23 May 2025 20:17:37 +0000
Message-ID: <410297.patch.1e97cdf527f9@nixpkgs.nixlore.dev>
In-Reply-To: <410297@nixpkgs.nixlore.dev>
References: <410297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410297/commits/1e97cdf527f9ac9e55264a578ce582c7515c2b7d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Danielhiversen/pySwitchbot/compare/refs/tags/0.62.2...refs/tags/0.64.1

Changelog: https://github.com/Danielhiversen/pySwitchbot/releases/tag/0.64.1
---
 pkgs/development/python-modules/pyswitchbot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyswitchbot/default.nix b/pkgs/development/python-modules/pyswitchbot/default.nix
index c9b8a791562f..1ad55f5019c4 100644
--- a/pkgs/development/python-modules/pyswitchbot/default.nix
+++ b/pkgs/development/python-modules/pyswitchbot/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "pyswitchbot";
-  version = "0.62.2";
+  version = "0.64.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "Danielhiversen";
     repo = "pySwitchbot";
     tag = version;
-    hash = "sha256-kYk1mMY73RKW7OkKyK5idN+ib8OsIoMiGB5i/trgMZc=";
+    hash = "sha256-G5r/if9YM/YspLLxA7TAz/Ewc0Ryqtm7SAA+mYwQXVo=";
   };
 
   build-system = [ setuptools ];
