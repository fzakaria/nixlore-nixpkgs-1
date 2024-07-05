From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harec: 0.24.0 -> 0.24.2-rc1
Date: Fri, 05 Jul 2024 16:47:48 +0000
Message-ID: <324863.patch.f83deca3018d@nixpkgs.nixlore.dev>
In-Reply-To: <324863@nixpkgs.nixlore.dev>
References: <324863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324863/commits/f83deca3018dbeef2bf8ab781b4abdf838f7f033
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harec/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/harec/package.nix b/pkgs/by-name/ha/harec/package.nix
index f0534064be3c..4b437abd4aa7 100644
--- a/pkgs/by-name/ha/harec/package.nix
+++ b/pkgs/by-name/ha/harec/package.nix
@@ -18,13 +18,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "harec";
-  version = "0.24.0";
+  version = "0.24.2-rc1";
 
   src = fetchFromSourcehut {
     owner = "~sircmpwn";
     repo = "harec";
     rev = finalAttrs.version;
-    hash = "sha256-NOfoCT/wKZ3CXYzXZq7plXcun+MXQicfzBOmetXN7Qs=";
+    hash = "sha256-unBegjmPamTsxnrjSbH/4eaeM1Tb54rWBSi3E8mkrjs=";
   };
 
   nativeBuildInputs = [ qbe ];
