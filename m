From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.asysocks: 0.2.12 -> 0.2.13
Date: Thu, 05 Sep 2024 20:24:40 +0000
Message-ID: <339899.patch.be9d2cbe07ff@nixpkgs.nixlore.dev>
In-Reply-To: <339899@nixpkgs.nixlore.dev>
References: <339899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339899/commits/be9d2cbe07ff2c7da09aa256778c1c9a8efe59cf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/skelsec/asysocks/releases/tag/0.2.13
---
 pkgs/development/python-modules/asysocks/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asysocks/default.nix b/pkgs/development/python-modules/asysocks/default.nix
index d0df75b17dd5..c57ae001443a 100644
--- a/pkgs/development/python-modules/asysocks/default.nix
+++ b/pkgs/development/python-modules/asysocks/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "asysocks";
-  version = "0.2.12";
+  version = "0.2.13";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-uilvJjuZrvdC2m4zhXCkbzLjwtbC1liWEZ20Ya7FYJ0=";
+    hash = "sha256-RBhbLEceY7cpMXOWfu87D15g7VzBt2UKMKlWnkn/Jfg=";
   };
 
   propagatedBuildInputs = [ asn1crypto ];
