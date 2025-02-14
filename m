From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] fixup! ansible: tidy-up using `pythonRelaxBuildDepsHook`
Date: Fri, 14 Feb 2025 19:39:27 +0000
Message-ID: <382125.patch.a5a4ae838e6e@nixpkgs.nixlore.dev>
In-Reply-To: <382125@nixpkgs.nixlore.dev>
References: <382125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382125/commits/a5a4ae838e6e0c8069a63e301a6f3203e6cb6a2f
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible/core.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
index 69707719c031..871ab2687809 100644
--- a/pkgs/development/python-modules/ansible/core.nix
+++ b/pkgs/development/python-modules/ansible/core.nix
@@ -80,7 +80,7 @@ buildPythonPackage rec {
     xmltodict
   ] ++ lib.optionals windowsSupport [ pywinrm ];
 
-  __structuredAttrs = true;  # required for pyRelaxBuildDeps
+  __structuredAttrs = true; # required for pyRelaxBuildDeps
   pythonRelaxBuildDeps = [ "setuptools" ];
   pythonRelaxDeps = [ "resolvelib" ];
 
