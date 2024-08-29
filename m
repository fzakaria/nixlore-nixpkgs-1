From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pg-gvm: fix build
Date: Thu, 29 Aug 2024 13:15:42 +0000
Message-ID: <338178.patch.4621ef449fdb@nixpkgs.nixlore.dev>
In-Reply-To: <338178@nixpkgs.nixlore.dev>
References: <338178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338178/commits/4621ef449fdbdc173b71fdf5253c112989997930
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pg-gvm/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pg/pg-gvm/package.nix b/pkgs/by-name/pg/pg-gvm/package.nix
index 96aa7a2f68b9..dca83ea0bdd6 100644
--- a/pkgs/by-name/pg/pg-gvm/package.nix
+++ b/pkgs/by-name/pg/pg-gvm/package.nix
@@ -37,6 +37,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     pkg-config
+    postgresql
   ];
 
   buildInputs = [
