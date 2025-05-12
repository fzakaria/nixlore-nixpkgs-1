From: "LawsOfScience" <thesandwichsupreme@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supercell-wx: 0.4.8 -> 0.4.9
Date: Mon, 12 May 2025 01:56:55 +0000
Message-ID: <406324.patch.e422100e592a@nixpkgs.nixlore.dev>
In-Reply-To: <406324@nixpkgs.nixlore.dev>
References: <406324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406324/commits/e422100e592a8096ea545c53b51a11075e745168
X-GitHub-Login: LawsOfScience
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update supercell-wx from v0.4.8 to v0.4.9.

Changelog: https://github.com/dpaulat/supercell-wx/releases/tag/v0.4.9-release
---
 pkgs/by-name/su/supercell-wx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/supercell-wx/package.nix b/pkgs/by-name/su/supercell-wx/package.nix
index 4ee9dfbe87f1..4836eca8ea3b 100644
--- a/pkgs/by-name/su/supercell-wx/package.nix
+++ b/pkgs/by-name/su/supercell-wx/package.nix
@@ -50,12 +50,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "supercell-wx";
-  version = "0.4.8";
+  version = "0.4.9";
   src = fetchFromGitHub {
     owner = "dpaulat";
     repo = "supercell-wx";
     rev = "refs/tags/v${finalAttrs.version}-release";
-    sha256 = "sha256-gKR5Mfzw5B4f4/dWintlbDHX3q+d1RmFE+MNp5uSSuc=";
+    sha256 = "sha256-3fVUxbGosN4Y4h8BJXUV7DNv7VZTma+IsV94+Zt8DCA=";
     fetchSubmodules = true;
   };
 
