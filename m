From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirpstack-fuota-server: 3.0.0-test.4-unstable-2024-04-02 -> 3.0.0-test.4
Date: Sun, 26 Jan 2025 10:10:19 +0000
Message-ID: <376932.patch.e4a203a4b319@nixpkgs.nixlore.dev>
In-Reply-To: <376932@nixpkgs.nixlore.dev>
References: <376932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376932/commits/e4a203a4b31934f3e5ecce1b0dc0f9833011f494
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirpstack-fuota-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chirpstack-fuota-server/package.nix b/pkgs/by-name/ch/chirpstack-fuota-server/package.nix
index d81d9ccb284e..ec181404a610 100644
--- a/pkgs/by-name/ch/chirpstack-fuota-server/package.nix
+++ b/pkgs/by-name/ch/chirpstack-fuota-server/package.nix
@@ -7,7 +7,7 @@
 }:
 buildGoModule rec {
   pname = "chirpstack-fuota-server";
-  version = "3.0.0-test.4-unstable-2024-04-02";
+  version = "3.0.0-test.4";
 
   src = fetchFromGitHub {
     owner = "chirpstack";
