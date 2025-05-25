From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mcpo: 0.0.15 -> 0.0.16
Date: Sun, 25 May 2025 16:13:10 +0000
Message-ID: <410836.patch.b1a91585bdb3@nixpkgs.nixlore.dev>
In-Reply-To: <410836@nixpkgs.nixlore.dev>
References: <410836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410836/commits/b1a91585bdb365ffb08cb9df0453473aa8b4fd75
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mcpo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mcpo/default.nix b/pkgs/development/python-modules/mcpo/default.nix
index 240cd680def9..300304aba822 100644
--- a/pkgs/development/python-modules/mcpo/default.nix
+++ b/pkgs/development/python-modules/mcpo/default.nix
@@ -24,7 +24,7 @@
 
 buildPythonPackage rec {
   pname = "mcpo";
-  version = "0.0.15";
+  version = "0.0.16";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -33,7 +33,7 @@ buildPythonPackage rec {
     owner = "open-webui";
     repo = "mcpo";
     tag = "v${version}";
-    hash = "sha256-b9zCeMwZdss/5bR6t7rvNWhVRJ8p3aIDEKwezU+CzB0=";
+    hash = "sha256-T4eAhPgm1ysf/+ZmqZxAoc0SwQbkl8x8lBGwamMYcpU=";
   };
 
   build-system = [
