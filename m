From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.gevent: remove python3Packages.opentracing usage
Date: Mon, 09 Dec 2024 17:41:19 +0000
Message-ID: <363656.patch.3e0e5a0dce7a@nixpkgs.nixlore.dev>
In-Reply-To: <363656@nixpkgs.nixlore.dev>
References: <363656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363656/commits/3e0e5a0dce7ada4ed38b29e0aa9000ad99546574
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gevent/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/gevent/default.nix b/pkgs/development/python-modules/gevent/default.nix
index 02df1ed58604..95156b9b9d9a 100644
--- a/pkgs/development/python-modules/gevent/default.nix
+++ b/pkgs/development/python-modules/gevent/default.nix
@@ -21,7 +21,6 @@
   # for passthru.tests
   dulwich,
   gunicorn,
-  opentracing,
   pika,
 }:
 
@@ -71,7 +70,6 @@ buildPythonPackage rec {
     inherit
       dulwich
       gunicorn
-      opentracing
       pika
       ;
   } // lib.filterAttrs (k: v: lib.hasInfix "gevent" k) python.pkgs;
