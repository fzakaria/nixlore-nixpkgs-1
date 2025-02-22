From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mutt: enable build parallelism
Date: Sat, 22 Feb 2025 16:05:26 +0000
Message-ID: <384278.patch.d89685e8edd9@nixpkgs.nixlore.dev>
In-Reply-To: <384278@nixpkgs.nixlore.dev>
References: <384278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384278/commits/d89685e8edd9a7fc5e2eb9cb5aaf15103af4c373
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mutt/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mu/mutt/package.nix b/pkgs/by-name/mu/mutt/package.nix
index c6042f61d55f..69a4c2fbca06 100644
--- a/pkgs/by-name/mu/mutt/package.nix
+++ b/pkgs/by-name/mu/mutt/package.nix
@@ -52,6 +52,7 @@ stdenv.mkDerivation rec {
       sha256 = "0b4i00chvx6zj9pcb06x2jysmrcb2znn831lcy32cgfds6gr3nsi";
     });
 
+  enableParallelBuilding = true;
   strictDeps = true;
 
   nativeBuildInputs = [
