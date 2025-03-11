From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] eigen_3_4_0: add pbsds as maintainer
Date: Tue, 11 Mar 2025 21:47:22 +0000
Message-ID: <389101.patch.c9bcec080d0b@nixpkgs.nixlore.dev>
In-Reply-To: <389101@nixpkgs.nixlore.dev>
References: <389101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389101/commits/c9bcec080d0bf3ec610941114c2c1c647868f784
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eigen_3_4_0/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ei/eigen_3_4_0/package.nix b/pkgs/by-name/ei/eigen_3_4_0/package.nix
index 069f486cb285..735a83b93cf7 100644
--- a/pkgs/by-name/ei/eigen_3_4_0/package.nix
+++ b/pkgs/by-name/ei/eigen_3_4_0/package.nix
@@ -43,6 +43,7 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [
       sander
       raskin
+      pbsds
     ];
     platforms = platforms.unix;
   };
