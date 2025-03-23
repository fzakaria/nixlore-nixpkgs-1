From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.nuitka: 2.2.3 -> 2.6.8
Date: Sun, 23 Mar 2025 11:06:57 +0000
Message-ID: <392341.patch.4254a7dcc58d@nixpkgs.nixlore.dev>
In-Reply-To: <392341@nixpkgs.nixlore.dev>
References: <392341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392341/commits/4254a7dcc58d5c3cde9c9c29989d7e71a2116e45
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 2.2.3 was not supporting python313. Updated to latest
---
 pkgs/development/python-modules/nuitka/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nuitka/default.nix b/pkgs/development/python-modules/nuitka/default.nix
index 45e7fa77eb03..734ea8a7b42c 100644
--- a/pkgs/development/python-modules/nuitka/default.nix
+++ b/pkgs/development/python-modules/nuitka/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "nuitka";
-  version = "2.2.3";
+  version = "2.6.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Nuitka";
     repo = "Nuitka";
     rev = version;
-    hash = "sha256-nKdCMgA92v9VsSgfktXDbSh3DyKsGlcTjpn0Y7u4rxU=";
+    hash = "sha256-zHXSfR5d0qgy0q9nGvbI1ZrwzDytD5YceskShpArCw4=";
   };
 
   build-system = [
