From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] python312Packages.jupyterhub-ldapauthenticator: 2.0.1 -> 2.0.2
Date: Thu, 05 Dec 2024 14:28:25 +0000
Message-ID: <362093.patch.079aec87443d@nixpkgs.nixlore.dev>
In-Reply-To: <362093@nixpkgs.nixlore.dev>
References: <362093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362093/commits/079aec87443d4303b04dd68d44bcbf062dc4c30c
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
index 79c5c99ff99e..1a2d61e76636 100644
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
     rev = "refs/tags/${version}";
-    hash = "sha256-pb1d0dqu3VGCsuibpYgncbqCM9fz09yyoKGcKb14f4k=";
+    hash = "sha256-xixgry/++E6RimB8wo1NF8SsfzxKL1ZlNQVrlBhQ674=";
   };
 
   build-system = [ setuptools ];
