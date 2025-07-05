From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] re-isearch: rm preInstall
Date: Sat, 05 Jul 2025 09:12:38 +0000
Message-ID: <422668.patch.a5e3edddf18d@nixpkgs.nixlore.dev>
In-Reply-To: <422668@nixpkgs.nixlore.dev>
References: <422668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422668/commits/a5e3edddf18d234fe424f868237272ee1012cbeb
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/re-isearch/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/re/re-isearch/package.nix b/pkgs/by-name/re/re-isearch/package.nix
index 11f85c2a1715..bf3e5d0be3a5 100644
--- a/pkgs/by-name/re/re-isearch/package.nix
+++ b/pkgs/by-name/re/re-isearch/package.nix
@@ -56,10 +56,6 @@ stdenv.mkDerivation {
     )
   '';
 
-  preInstall = ''
-    mkdir -p $out/{bin,lib}
-  '';
-
   installPhase = ''
     runHook preInstall
 
