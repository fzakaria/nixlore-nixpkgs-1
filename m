From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.apsystems-ez1: 2.3.0 -> 2.4.0
Date: Fri, 22 Nov 2024 12:18:17 +0000
Message-ID: <358129.patch.219b984dfe32@nixpkgs.nixlore.dev>
In-Reply-To: <358129@nixpkgs.nixlore.dev>
References: <358129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358129/commits/219b984dfe32df632dbc8eb825a93d07ade12082
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SonnenladenGmbH/APsystems-EZ1-API/compare/refs/tags/2.3.0...2.4.0

Changelog: https://github.com/SonnenladenGmbH/APsystems-EZ1-API/releases/tag/2.4.0
---
 pkgs/development/python-modules/apsystems-ez1/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/apsystems-ez1/default.nix b/pkgs/development/python-modules/apsystems-ez1/default.nix
index f9a50715322b..265526e5e7b0 100644
--- a/pkgs/development/python-modules/apsystems-ez1/default.nix
+++ b/pkgs/development/python-modules/apsystems-ez1/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "apsystems-ez1";
-  version = "2.3.0";
+  version = "2.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SonnenladenGmbH";
     repo = "APsystems-EZ1-API";
     rev = "refs/tags/${version}";
-    hash = "sha256-CG+QpdJfZt1S6IDDjabRjwuRflURFc1QYo39kf/p0Zw=";
+    hash = "sha256-H4vhF4CgZmKmBF+v6SpnpIOlPBkFLL50W+Ua+gDr/7I=";
   };
 
   build-system = [ poetry-core ];
