From: "Rob" <86313040+robert-manchester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.nuitka: 1.1.5 -> 1.8.4
Date: Sat, 28 Oct 2023 20:09:35 +0000
Message-ID: <264023.patch.61df5d13187b@nixpkgs.nixlore.dev>
In-Reply-To: <264023@nixpkgs.nixlore.dev>
References: <264023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264023/commits/61df5d13187b0633e6f264f4c9adb052d020399a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nuitka.net/posts/nuitka-release-18.html
---
 pkgs/development/python-modules/nuitka/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nuitka/default.nix b/pkgs/development/python-modules/nuitka/default.nix
index ca2272ac1bd5..e7637eda16d3 100644
--- a/pkgs/development/python-modules/nuitka/default.nix
+++ b/pkgs/development/python-modules/nuitka/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "nuitka";
-  version = "1.1.5";
+  version = "1.8.4";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "Nuitka";
     repo = "Nuitka";
     rev = version;
-    hash = "sha256-8eWOcxATVS866nlN39b2VU1CuXAfcn0yQsDweHS2yDU=";
+    hash = "sha256-spa3V9KEjqmwnHSuxLLIu9hJk5PrRwNyOw72sfxBVKo=";
   };
 
   nativeCheckInputs = [ vmprof ];
