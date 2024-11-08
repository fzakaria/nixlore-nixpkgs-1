From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/40] cargo-duplicates: remove curl from nativeBuildInputs
Date: Fri, 08 Nov 2024 05:11:24 +0000
Message-ID: <354399.patch.778fd82baf1f@nixpkgs.nixlore.dev>
In-Reply-To: <354399@nixpkgs.nixlore.dev>
References: <354399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354399/commits/778fd82baf1fee5affe9b1cabfc569fa7238779f
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-duplicates/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ca/cargo-duplicates/package.nix b/pkgs/by-name/ca/cargo-duplicates/package.nix
index c04dc2ac571d..09447ead95db 100644
--- a/pkgs/by-name/ca/cargo-duplicates/package.nix
+++ b/pkgs/by-name/ca/cargo-duplicates/package.nix
@@ -24,7 +24,6 @@ rustPlatform.buildRustPackage rec {
   cargoHash = "sha256-xkPvbC/ot4U3gca57pEEze0jaQhUAZV1MEX0E6E1BmE=";
 
   nativeBuildInputs = [
-    curl
     pkg-config
   ];
 
