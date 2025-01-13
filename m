From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirpstack-fuota-server: 3.0.0-test.4-unstable-2024-04-02 -> 3.0.0-test.4
Date: Mon, 13 Jan 2025 02:35:57 +0000
Message-ID: <373349.patch.1c924a1d9c44@nixpkgs.nixlore.dev>
In-Reply-To: <373349@nixpkgs.nixlore.dev>
References: <373349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373349/commits/1c924a1d9c44e06073ae68454c1a4c4231afffc7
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
