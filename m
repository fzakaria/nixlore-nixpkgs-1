From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinxcontrib-apidoc: add missing pbr dependency
Date: Sat, 12 Dec 2026 00:39:28 +0000
Message-ID: <601105.patch.9ed3b2d0cefc@nixpkgs.nixlore.dev>
In-Reply-To: <601105@nixpkgs.nixlore.dev>
References: <601105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601105/commits/9ed3b2d0cefcd776927ecee9461f441b4ffa1d5d
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/sphinxcontrib-apidoc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/sphinxcontrib-apidoc/default.nix b/pkgs/development/python-modules/sphinxcontrib-apidoc/default.nix
index 743a1527c01d..55d16ee17c9e 100644
--- a/pkgs/development/python-modules/sphinxcontrib-apidoc/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-apidoc/default.nix
@@ -31,6 +31,8 @@ buildPythonPackage (finalAttrs: {
     setuptools
   ];
 
+  dependencies = [ pbr ];
+
   # Check is disabled due to circular dependency of sphinx
   doCheck = false;
 
