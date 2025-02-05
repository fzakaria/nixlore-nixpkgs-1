From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 94/96] python313Packages.aioswitcher: fix tests
Date: Wed, 05 Feb 2025 19:52:13 +0000
Message-ID: <379685.patch.a2598c826836@nixpkgs.nixlore.dev>
In-Reply-To: <379685@nixpkgs.nixlore.dev>
References: <379685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379685/commits/a2598c8268365fb2294876ad15d2e8565d6f9862
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioswitcher/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/aioswitcher/default.nix b/pkgs/development/python-modules/aioswitcher/default.nix
index 3c28761217df..72d1c8dd8ac7 100644
--- a/pkgs/development/python-modules/aioswitcher/default.nix
+++ b/pkgs/development/python-modules/aioswitcher/default.nix
@@ -13,6 +13,7 @@
   pytestCheckHook,
   pythonAtLeast,
   pythonOlder,
+  pytz,
   time-machine,
 }:
 
@@ -52,6 +53,7 @@ buildPythonPackage rec {
     pytest-mockservers
     pytest-resource-path
     pytestCheckHook
+    pytz
     time-machine
   ];
 
