From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.asttokens: 2.4.1 -> 3.0.0
Date: Sat, 30 Nov 2024 22:26:23 +0000
Message-ID: <360580.patch.c87ab947c00a@nixpkgs.nixlore.dev>
In-Reply-To: <360580@nixpkgs.nixlore.dev>
References: <360580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360580/commits/c87ab947c00a773a0994f30b999e691ff1d95f9f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asttokens/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asttokens/default.nix b/pkgs/development/python-modules/asttokens/default.nix
index a725032d7548..eb152a97fc6f 100644
--- a/pkgs/development/python-modules/asttokens/default.nix
+++ b/pkgs/development/python-modules/asttokens/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "asttokens";
-  version = "2.4.1";
+  version = "3.0.0";
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-sDhpcYuppusCfhNL/fafOKI21oHIPBYNUQdorxElS6A=";
+    hash = "sha256-Dc2Lqo1isMHRGLOZst26PEr/Jx0Nep4NTBaBx5A1u8c=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
