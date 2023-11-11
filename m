From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python311Packages.pymetno: remove pytz
Date: Sat, 11 Nov 2023 01:58:26 +0000
Message-ID: <266762.patch.4cde58f0124d@nixpkgs.nixlore.dev>
In-Reply-To: <266762@nixpkgs.nixlore.dev>
References: <266762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266762/commits/4cde58f0124d6d2b919ff76b4d8f3a316d39e425
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymetno/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymetno/default.nix b/pkgs/development/python-modules/pymetno/default.nix
index 2847f4cbe8b2..4e16030d9575 100644
--- a/pkgs/development/python-modules/pymetno/default.nix
+++ b/pkgs/development/python-modules/pymetno/default.nix
@@ -3,7 +3,6 @@
 , fetchFromGitHub
 , aiohttp
 , async-timeout
-, pytz
 , xmltodict
 , pythonOlder
 }:
@@ -25,7 +24,6 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     aiohttp
     async-timeout
-    pytz
     xmltodict
   ];
 
