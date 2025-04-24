From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.typer-shell: relax rich
Date: Thu, 24 Apr 2025 09:22:59 +0000
Message-ID: <401365.patch.b3ea80394151@nixpkgs.nixlore.dev>
In-Reply-To: <401365@nixpkgs.nixlore.dev>
References: <401365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401365/commits/b3ea80394151ab7ae090991936526a047e9bce80
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/typer-shell/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/typer-shell/default.nix b/pkgs/development/python-modules/typer-shell/default.nix
index 61052dcd5eb7..07f3ea5528ec 100644
--- a/pkgs/development/python-modules/typer-shell/default.nix
+++ b/pkgs/development/python-modules/typer-shell/default.nix
@@ -28,6 +28,7 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [
     "iterfzf"
+    "rich"
     "typer"
   ];
 
