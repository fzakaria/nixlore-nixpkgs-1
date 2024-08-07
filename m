From: =?utf-8?q?Andr=C3=A9_Breda?= <andrebreda@tecnico.ulisboa.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python31{1,2}Packages.pysubs2: 1.6.1 -> 1.7.3
Date: Wed, 07 Aug 2024 21:47:50 +0000
Message-ID: <333098.patch.a7c7290b039a@nixpkgs.nixlore.dev>
In-Reply-To: <333098@nixpkgs.nixlore.dev>
References: <333098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333098/commits/a7c7290b039af68454d7797ee7427ae1d2629d79
X-GitHub-Login: abread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysubs2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysubs2/default.nix b/pkgs/development/python-modules/pysubs2/default.nix
index 71fbf56b77c2..e03a87fffda0 100644
--- a/pkgs/development/python-modules/pysubs2/default.nix
+++ b/pkgs/development/python-modules/pysubs2/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pysubs2";
-  version = "1.6.1";
+  version = "1.7.3";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "tkarabela";
     repo = pname;
     rev = version;
-    hash = "sha256-0bW9aB6ERRQK3psqeU0Siyi/8drEGisAp8UtTfOKlp0=";
+    hash = "sha256-PrpN+w/gCi7S9OmD6kbbvL9VlZEfy1DbehFTwjxsibA=";
   };
 
   nativeBuildInputs = [ setuptools ];
