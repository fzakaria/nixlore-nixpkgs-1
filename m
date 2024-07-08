From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] python3Packages.celery: add redis as optional dependency
Date: Mon, 08 Jul 2024 13:08:23 +0000
Message-ID: <325541.patch.e5af89bd6995@nixpkgs.nixlore.dev>
In-Reply-To: <325541@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541/commits/e5af89bd6995c195d4aa4471d1d71a251bf1600d
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/celery/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/celery/default.nix b/pkgs/development/python-modules/celery/default.nix
index abdc5fb184e4..d5c372c5d498 100644
--- a/pkgs/development/python-modules/celery/default.nix
+++ b/pkgs/development/python-modules/celery/default.nix
@@ -14,6 +14,7 @@
   msgpack,
   nixosTests,
   pymongo,
+  redis,
   pytest-celery,
   pytest-click,
   pytest-subtests,
@@ -59,6 +60,7 @@ buildPythonPackage rec {
     mongodb = [ pymongo ];
     msgpack = [ msgpack ];
     yaml = [ pyyaml ];
+    redis = [ redis ];
   };
 
   nativeCheckInputs = [
