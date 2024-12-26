From: "Rishik Yalamanchili" <73787402+Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtualenv: 20.26.6 -> 20.28.0
Date: Thu, 26 Dec 2024 08:25:30 +0000
Message-ID: <368264.patch.88c14c37e633@nixpkgs.nixlore.dev>
In-Reply-To: <368264@nixpkgs.nixlore.dev>
References: <368264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368264/commits/88c14c37e6339b80c720480495f9aba51a8f43d9
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/virtualenv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/virtualenv/default.nix b/pkgs/development/python-modules/virtualenv/default.nix
index 660859b95769..737e471ffe8b 100644
--- a/pkgs/development/python-modules/virtualenv/default.nix
+++ b/pkgs/development/python-modules/virtualenv/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "virtualenv";
-  version = "20.26.6";
+  version = "20.28.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-KArt4JoqXDF+QJoAEC5wd8ZDLFo48O+TjmQ4BaetLEg=";
+    hash = "sha256-LJwyYruOe4fqgB1xX65EleYDJFDHHSMJvpVQ5zZASao=";
   };
 
   nativeBuildInputs = [
