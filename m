From: "Paul-Nicolas Madelaine" <pnm@pnm.tf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fstar: remove pnmadelaine as maintainer
Date: Mon, 20 Jan 2025 14:31:30 +0000
Message-ID: <375323.patch.1eb41e586b4c@nixpkgs.nixlore.dev>
In-Reply-To: <375323@nixpkgs.nixlore.dev>
References: <375323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375323/commits/1eb41e586b4cb5edf9a6a5d2649a5306aff29b2c
X-GitHub-Login: pnmadelaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/fstar/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/fstar/default.nix b/pkgs/development/compilers/fstar/default.nix
index d32158784b09..3d738444f533 100644
--- a/pkgs/development/compilers/fstar/default.nix
+++ b/pkgs/development/compilers/fstar/default.nix
@@ -86,7 +86,6 @@ stdenv.mkDerivation {
     license = licenses.asl20;
     maintainers = with maintainers; [
       gebner
-      pnmadelaine
     ];
     mainProgram = "fstar.exe";
     platforms = with platforms; darwin ++ linux;
