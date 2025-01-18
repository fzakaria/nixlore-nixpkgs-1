From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] python312Packages.jupyterhub-ldapauthenticator: 2.0.1 -> 2.0.2
Date: Sat, 18 Jan 2025 09:01:39 +0000
Message-ID: <374760.patch.6d34e47c40e8@nixpkgs.nixlore.dev>
In-Reply-To: <374760@nixpkgs.nixlore.dev>
References: <374760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374760/commits/6d34e47c40e8032942ff9baf5b0723e8330595e6
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jupyterhub/ldapauthenticator/compare/refs/tags/2.0.1...2.0.2

Changelog: https://github.com/jupyterhub/ldapauthenticator/blob/2.0.2/CHANGELOG.md
---
 .../python-modules/jupyterhub-ldapauthenticator/default.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jupyterhub-ldapauthenticator/default.nix b/pkgs/development/python-modules/jupyterhub-ldapauthenticator/default.nix
index 0121e2e6c2d3..114177120de6 100644
--- a/pkgs/development/python-modules/jupyterhub-ldapauthenticator/default.nix
+++ b/pkgs/development/python-modules/jupyterhub-ldapauthenticator/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "jupyterhub-ldapauthenticator";
-  version = "2.0.1";
+  version = "2.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jupyterhub";
     repo = "ldapauthenticator";
     tag = version;
-    hash = "sha256-pb1d0dqu3VGCsuibpYgncbqCM9fz09yyoKGcKb14f4k=";
+    hash = "sha256-xixgry/++E6RimB8wo1NF8SsfzxKL1ZlNQVrlBhQ674=";
   };
 
   build-system = [ setuptools ];
