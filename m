From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.urwid-readline: 0.13 -> 0.14
Date: Mon, 26 Feb 2024 01:56:29 +0000
Message-ID: <291465.patch.97c12ac3507e@nixpkgs.nixlore.dev>
In-Reply-To: <291465@nixpkgs.nixlore.dev>
References: <291465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291465/commits/97c12ac3507e44be7ff763cef4db50bf8b30ce9a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rr-/urwid_readline/compare/refs/tags/0.13...0.14
---
 pkgs/development/python-modules/urwid-readline/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/urwid-readline/default.nix b/pkgs/development/python-modules/urwid-readline/default.nix
index afc87212fbf0..3e47f886cdb7 100644
--- a/pkgs/development/python-modules/urwid-readline/default.nix
+++ b/pkgs/development/python-modules/urwid-readline/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "urwid-readline";
-  version = "0.13";
+  version = "0.14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rr-";
     repo = "urwid_readline";
     rev = "refs/tags/${version}";
-    hash = "sha256-D6NHK6jBSsr0yEAqD4wseaBAn9uSrmx5TpnWMK5BM3k=";
+    hash = "sha256-ZTg+GZnu7R6Jf2+SIwVo57yHnjwuY92DElTJs8oRErE=";
   };
 
   nativeBuildInputs = [
