From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] frr: avoid using finalAttrs.pname
Date: Mon, 17 Feb 2025 14:43:55 +0000
Message-ID: <382840.patch.d009fc44e054@nixpkgs.nixlore.dev>
In-Reply-To: <382840@nixpkgs.nixlore.dev>
References: <382840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382840/commits/d009fc44e05465a24e4e4f98ac8c816f1d5dc8fc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/frr/package.nix b/pkgs/by-name/fr/frr/package.nix
index f1bee212713e..465b6c3b5620 100644
--- a/pkgs/by-name/fr/frr/package.nix
+++ b/pkgs/by-name/fr/frr/package.nix
@@ -86,8 +86,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "FRRouting";
-    repo = finalAttrs.pname;
-    rev = "${finalAttrs.pname}-${finalAttrs.version}";
+    repo = "frr";
+    rev = "frr-${finalAttrs.version}";
     hash = "sha256-TWqW6kI5dDl6IW2Ql6eeySDSyxp0fPgcJOOX1JxjAxs=";
   };
 
