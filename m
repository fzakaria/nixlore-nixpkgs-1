From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pocl: 6.0-unstable-2025-01-02 -> 7.0
Date: Sun, 25 May 2025 22:49:14 +0000
Message-ID: <410943.patch.528ef2d26f24@nixpkgs.nixlore.dev>
In-Reply-To: <410943@nixpkgs.nixlore.dev>
References: <410943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410943/commits/528ef2d26f24c4eb2fc4a4df79927a55a3e97b65
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pocl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/pocl/package.nix b/pkgs/by-name/po/pocl/package.nix
index 4075762f19e5..671b6592bb2f 100644
--- a/pkgs/by-name/po/pocl/package.nix
+++ b/pkgs/by-name/po/pocl/package.nix
@@ -41,13 +41,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "pocl";
-  version = "6.0-unstable-2025-01-02";
+  version = "7.0";
 
   src = fetchFromGitHub {
     owner = "pocl";
     repo = "pocl";
-    rev = "acf4ea163b7346d20b3023d41c1141f094acc755";
-    hash = "sha256-d/BD8YkdMYtu6yFlGNXrsz7PVIrzBvvYLU1JRv7ZJmc=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pyolM0SR6xiwhad7K0mX9I/PKbIa8Ltin0CYoA1U/qo=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
