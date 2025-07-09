From: "Thibaut Smith" <thibaut.smith@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nagstamon: add missing dependency setuptools
Date: Wed, 09 Jul 2025 15:25:40 +0000
Message-ID: <423811.patch.4d6eb79c6d0d@nixpkgs.nixlore.dev>
In-Reply-To: <423811@nixpkgs.nixlore.dev>
References: <423811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423811/commits/4d6eb79c6d0d8682d5e090190d7f7536f9ef101c
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nagstamon/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/na/nagstamon/package.nix b/pkgs/by-name/na/nagstamon/package.nix
index 2145411fee4a..4e0bb61499c3 100644
--- a/pkgs/by-name/na/nagstamon/package.nix
+++ b/pkgs/by-name/na/nagstamon/package.nix
@@ -45,6 +45,7 @@ python3Packages.buildPythonApplication rec {
     python-dateutil
     requests
     requests-kerberos
+    setuptools
   ];
 
   nativeCheckInputs = with python3Packages; [
