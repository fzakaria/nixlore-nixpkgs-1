From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] attic-client: add defelo as maintainer
Date: Tue, 08 Jul 2025 13:46:25 +0000
Message-ID: <423483.patch.f90116356171@nixpkgs.nixlore.dev>
In-Reply-To: <423483@nixpkgs.nixlore.dev>
References: <423483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423483/commits/f9011635617177e41de5f81bafd9a117d3d18f44
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/attic-client/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/at/attic-client/package.nix b/pkgs/by-name/at/attic-client/package.nix
index 98904f414bed..261e63193d29 100644
--- a/pkgs/by-name/at/attic-client/package.nix
+++ b/pkgs/by-name/at/attic-client/package.nix
@@ -71,6 +71,7 @@ rustPlatform.buildRustPackage {
     maintainers = with lib.maintainers; [
       zhaofengli
       aciceri
+      defelo
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "attic";
