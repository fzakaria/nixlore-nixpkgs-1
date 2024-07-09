From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.xlib: don't use nose
Date: Tue, 09 Jul 2024 14:48:17 +0000
Message-ID: <325872.patch.78f943535f49@nixpkgs.nixlore.dev>
In-Reply-To: <325872@nixpkgs.nixlore.dev>
References: <325872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325872/commits/78f943535f499c87972213eb44943c915a5b31fe
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xlib/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/xlib/default.nix b/pkgs/development/python-modules/xlib/default.nix
index d01c81883e54..97672413a4dd 100644
--- a/pkgs/development/python-modules/xlib/default.nix
+++ b/pkgs/development/python-modules/xlib/default.nix
@@ -9,7 +9,6 @@
   xorg,
   python,
   mock,
-  pynose,
   pytestCheckHook,
   util-linux,
 }:
@@ -39,7 +38,6 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     mock
-    pynose
     util-linux
     xorg.xauth
     xorg.xvfb
