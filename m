From: "Cory Schwartz" <cory.is.evil@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] space2meta: correct fmt
Date: Tue, 06 May 2025 21:07:09 +0000
Message-ID: <404752.patch.0089fac8562a@nixpkgs.nixlore.dev>
In-Reply-To: <404752@nixpkgs.nixlore.dev>
References: <404752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404752/commits/0089fac8562ade56c1cbf92b540d92c9ce2e77b6
X-GitHub-Login: coryschwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/space2meta/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/space2meta/package.nix b/pkgs/by-name/sp/space2meta/package.nix
index bb9a6740a7f1..f30e8a004622 100644
--- a/pkgs/by-name/sp/space2meta/package.nix
+++ b/pkgs/by-name/sp/space2meta/package.nix
@@ -5,7 +5,7 @@
   cmake,
 }:
 
-stdenv.mkDerivation( finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "space2meta";
   version = "0.2.0";
 
