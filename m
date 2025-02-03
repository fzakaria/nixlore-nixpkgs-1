From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.bork: relax urllib3 dependency
Date: Mon, 03 Feb 2025 12:03:14 +0000
Message-ID: <379082.patch.c0b726bf27e8@nixpkgs.nixlore.dev>
In-Reply-To: <379082@nixpkgs.nixlore.dev>
References: <379082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379082/commits/c0b726bf27e8cabfbe6c448e98a51b55e1c9a54e
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bork/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/bork/default.nix b/pkgs/development/python-modules/bork/default.nix
index 2ce41db7c671..31e0e4e82b6a 100644
--- a/pkgs/development/python-modules/bork/default.nix
+++ b/pkgs/development/python-modules/bork/default.nix
@@ -35,6 +35,7 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [
     "packaging"
+    "urllib3"
   ];
 
   dependencies =
