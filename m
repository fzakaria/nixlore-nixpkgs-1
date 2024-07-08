From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/46] python312Packaegs.kazoo: remove pynose
Date: Mon, 08 Jul 2024 23:32:46 +0000
Message-ID: <325669.patch.1a4a79ab61ff@nixpkgs.nixlore.dev>
In-Reply-To: <325669@nixpkgs.nixlore.dev>
References: <325669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325669/commits/1a4a79ab61ff831ad138f4f0633c9724db62c94e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was apparently unused.
---
 pkgs/development/python-modules/kazoo/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/kazoo/default.nix b/pkgs/development/python-modules/kazoo/default.nix
index 8b0c78d705ed..d2179d833223 100644
--- a/pkgs/development/python-modules/kazoo/default.nix
+++ b/pkgs/development/python-modules/kazoo/default.nix
@@ -5,7 +5,6 @@
   six,
   eventlet,
   gevent,
-  pynose,
   mock,
   coverage,
   pkgs,
@@ -25,7 +24,6 @@ buildPythonPackage rec {
   buildInputs = [
     eventlet
     gevent
-    pynose
     mock
     coverage
     pkgs.openjdk8
