From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.overrides: 7.4.0 -> 7.6.0
Date: Sun, 21 Jan 2024 10:16:03 +0000
Message-ID: <282544.patch.eec2de86cf4d@nixpkgs.nixlore.dev>
In-Reply-To: <282544@nixpkgs.nixlore.dev>
References: <282544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282544/commits/eec2de86cf4d141de08667251e8551bdd4907b3b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mkorpela/overrides/compare/refs/tags/7.4.0...7.6.0

Changelog: https://github.com/mkorpela/overrides/releases/tag/7.6.0
---
 pkgs/development/python-modules/overrides/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/overrides/default.nix b/pkgs/development/python-modules/overrides/default.nix
index 8109a428140d..7c2f5e892267 100644
--- a/pkgs/development/python-modules/overrides/default.nix
+++ b/pkgs/development/python-modules/overrides/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "overrides";
-  version = "7.4.0";
+  version = "7.6.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "mkorpela";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-7fbuBcb47BTVxAoKokZmGdIwHSyfyfSiCAZ4XZjWz60=";
+    hash = "sha256-UdahbhmRfuxKTxb6Afjny/hMgXX1UuDUrIcLjZ0Jtak=";
   };
 
   nativeCheckInputs = [
