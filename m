From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.channels: 4.1.0 -> 4.2.0
Date: Sat, 16 Nov 2024 09:45:00 +0000
Message-ID: <356426.patch.64654ee5e786@nixpkgs.nixlore.dev>
In-Reply-To: <356426@nixpkgs.nixlore.dev>
References: <356426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356426/commits/64654ee5e786e4dc5657ec3e5dad5f504fa445fb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/django/channels/compare/refs/tags/4.1.0...4.2.0

Changelog: https://github.com/django/channels/blob/4.2.0/CHANGELOG.txt
---
 pkgs/development/python-modules/channels/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/channels/default.nix b/pkgs/development/python-modules/channels/default.nix
index df15fbdf4c75..6611b3bae32e 100644
--- a/pkgs/development/python-modules/channels/default.nix
+++ b/pkgs/development/python-modules/channels/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "channels";
-  version = "4.1.0";
+  version = "4.2.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "django";
     repo = "channels";
     rev = "refs/tags/${version}";
-    hash = "sha256-JUU1N+Sc7t//0vEdkgQy20iVKgHr4Ys+XnLgqPMcKM8=";
+    hash = "sha256-JkmS+QVF1MTdLID+c686Fd8L3kA+AIr7sLCaAoABh+s=";
   };
 
   build-system = [ setuptools ];
