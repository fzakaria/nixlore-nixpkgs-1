From: "IamPyu" <157995226+IamPyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] base16-schemes: unstable-2024-01-14 -> unstable-2024-06-21
Date: Sat, 22 Jun 2024 23:22:09 +0000
Message-ID: <321853.patch.8ea0a2fa2e98@nixpkgs.nixlore.dev>
In-Reply-To: <321853@nixpkgs.nixlore.dev>
References: <321853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321853/commits/8ea0a2fa2e98c4ab5dafe1b3c70b3826f2144b26
X-GitHub-Login: IamPyu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

base16-schemes: unstable-2024-01-14 -> unstable-2024-06-21
---
 pkgs/data/themes/base16-schemes/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/themes/base16-schemes/default.nix b/pkgs/data/themes/base16-schemes/default.nix
index b910ba8c6cf6..b8b7da40212e 100644
--- a/pkgs/data/themes/base16-schemes/default.nix
+++ b/pkgs/data/themes/base16-schemes/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "base16-schemes";
-  version = "unstable-2024-01-14";
+  version = "unstable-2024-06-21";
 
   src = fetchFromGitHub {
     owner = "tinted-theming";
     repo = "schemes";
-    rev = "395074124283df993571f2abb9c713f413b76e6e";
-    sha256 = "sha256-9LmwYbtTxNFiP+osqRUbOXghJXpYvyvAwBwW80JMO7s=";
+    rev = "ef9a4c3c384624694608adebf0993d7a3bed3cf2";
+    sha256 = "sha256-9i9IjZcjvinb/214x5YShUDBZBC2189HYs26uGy/Hck=";
   };
 
   installPhase = ''
