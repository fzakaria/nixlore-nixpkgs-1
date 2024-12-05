From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-open: 3.0.0 -> 3.1.0
Date: Thu, 05 Dec 2024 15:27:54 +0000
Message-ID: <362111.patch.f9627eafd429@nixpkgs.nixlore.dev>
In-Reply-To: <362111@nixpkgs.nixlore.dev>
References: <362111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362111/commits/f9627eafd4298cc754172f46da0325e6e4370bcf
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/paulirish/git-open/compare/v3.0.0...v3.1.0
---
 pkgs/by-name/gi/git-open/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-open/package.nix b/pkgs/by-name/gi/git-open/package.nix
index 1b4153f2ad1d..01d03dfef784 100644
--- a/pkgs/by-name/gi/git-open/package.nix
+++ b/pkgs/by-name/gi/git-open/package.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "git-open";
-  version = "3.0.0";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "paulirish";
     repo = "git-open";
     rev = "v${version}";
-    sha256 = "sha256-Bag2rI2uR7ilkg2ozjR8tPXqKz5XjiY7WAUJKTVTXd8=";
+    sha256 = "sha256-bZOknoRMkPqm1pFFFbvrHrSi90ANLEE5fLcABYHov6Q=";
   };
 
   nativeBuildInputs = [ installShellFiles makeWrapper pandoc ];
