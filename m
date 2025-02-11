From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python312Packages.textual-dev: fix build
Date: Tue, 11 Feb 2025 00:42:30 +0000
Message-ID: <381030.patch.9656eabb8645@nixpkgs.nixlore.dev>
In-Reply-To: <381030@nixpkgs.nixlore.dev>
References: <381030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381030/commits/9656eabb8645fe41da8c47e7281bfed396324a26
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/textual-dev/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/textual-dev/default.nix b/pkgs/development/python-modules/textual-dev/default.nix
index d1a78f756c99..a3e8787a5bb7 100644
--- a/pkgs/development/python-modules/textual-dev/default.nix
+++ b/pkgs/development/python-modules/textual-dev/default.nix
@@ -8,6 +8,7 @@
   poetry-core,
   pythonOlder,
   textual,
+  textual-serve,
   typing-extensions,
 }:
 
@@ -32,6 +33,7 @@ buildPythonPackage rec {
     click
     msgpack
     textual
+    textual-serve
     typing-extensions
   ];
 
