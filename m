From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pyghmi: add pbr to build-system
Date: Fri, 21 Feb 2025 08:49:06 +0000
Message-ID: <383866.patch.5a37e0f4b106@nixpkgs.nixlore.dev>
In-Reply-To: <383866@nixpkgs.nixlore.dev>
References: <383866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383866/commits/5a37e0f4b1062724153e081fd89de67e370f07d9
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/pyghmi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyghmi/default.nix b/pkgs/development/python-modules/pyghmi/default.nix
index e70e665f56ab..f2aec6979c53 100644
--- a/pkgs/development/python-modules/pyghmi/default.nix
+++ b/pkgs/development/python-modules/pyghmi/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     hash = "sha256-nJEL9x/+fZT/vpAKL5qVLXYVPcMvUXT9WSEvHzOrGZU=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ pbr setuptools ];
 
   nativeBuildInputs = [ wheel ];
 
