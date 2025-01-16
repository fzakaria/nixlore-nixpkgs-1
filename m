From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.wirerope: 0.4.8 -> 1.0.0
Date: Thu, 16 Jan 2025 22:53:10 +0000
Message-ID: <374396.patch.f595792f6d65@nixpkgs.nixlore.dev>
In-Reply-To: <374396@nixpkgs.nixlore.dev>
References: <374396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374396/commits/f595792f6d65d4c63ae917e005d7994d988cb8f9
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/youknowone/wirerope/releases/tag/1.0.0
---
 pkgs/development/python-modules/wirerope/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wirerope/default.nix b/pkgs/development/python-modules/wirerope/default.nix
index 67976f7329fd..10622e40b2b4 100644
--- a/pkgs/development/python-modules/wirerope/default.nix
+++ b/pkgs/development/python-modules/wirerope/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "wirerope";
-  version = "0.4.8";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "youknowone";
     repo = "wirerope";
     rev = version;
-    hash = "sha256-Qb0gTCtVWdvZnwS6+PHoBr0syHtpfRI8ugh7zO7k9rk=";
+    hash = "sha256-oojnv+2+nwL/TJhN+QZ5eiV6WGHC3SCxBQrCri0aHQc=";
   };
 
   build-system = [ setuptools ];
