From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.asyncio-dgram: 2.1.2 -> 2.2.0
Date: Sat, 11 May 2024 08:17:14 +0000
Message-ID: <310773.patch.a2b24da9ffc0@nixpkgs.nixlore.dev>
In-Reply-To: <310773@nixpkgs.nixlore.dev>
References: <310773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310773/commits/a2b24da9ffc03f41422e8d15c7c92b4fd9269c67
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jsbronder/asyncio-dgram/compare/refs/tags/v2.1.2...v2.2.0

Changelog: https://github.com/jsbronder/asyncio-dgram/blob/v2.2.0/ChangeLog
---
 pkgs/development/python-modules/asyncio-dgram/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/asyncio-dgram/default.nix b/pkgs/development/python-modules/asyncio-dgram/default.nix
index f999cd3b3b34..cc0629b7463f 100644
--- a/pkgs/development/python-modules/asyncio-dgram/default.nix
+++ b/pkgs/development/python-modules/asyncio-dgram/default.nix
@@ -9,15 +9,15 @@
 
 buildPythonPackage rec {
   pname = "asyncio-dgram";
-  version = "2.1.2";
+  version = "2.2.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.5";
 
   src = fetchFromGitHub {
     owner = "jsbronder";
-    repo = pname;
-    rev = "refs/tagsv${version}";
+    repo = "asyncio-dgram";
+    rev = "refs/tags/v${version}";
     hash = "sha256-Eb/9JtgPT2yOlfnn5Ox8M0kcQhSlRCuX8+Rq6amki8Q=";
   };
 
