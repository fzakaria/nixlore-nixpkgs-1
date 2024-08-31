From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.flask-security: tests depend on requests
Date: Sat, 31 Aug 2024 04:13:49 +0000
Message-ID: <338531.patch.6285798ae9a0@nixpkgs.nixlore.dev>
In-Reply-To: <338531@nixpkgs.nixlore.dev>
References: <338531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338531/commits/6285798ae9a0a86ed5d69af6a2c641ec2d120389
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-security/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/flask-security/default.nix b/pkgs/development/python-modules/flask-security/default.nix
index 8cfc0f5996b9..558880850878 100644
--- a/pkgs/development/python-modules/flask-security/default.nix
+++ b/pkgs/development/python-modules/flask-security/default.nix
@@ -46,6 +46,7 @@
   peewee,
   pony,
   pytestCheckHook,
+  requests,
   zxcvbn,
 }:
 
@@ -114,6 +115,7 @@ buildPythonPackage rec {
       peewee
       pony
       pytestCheckHook
+      requests
       zxcvbn
     ]
     ++ optional-dependencies.babel
