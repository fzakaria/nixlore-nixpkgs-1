From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirpstack-fuota-server: 3.0.0-test.4-unstable-2024-04-02 -> 3.0.0-test.4
Date: Wed, 11 Dec 2024 19:56:33 +0000
Message-ID: <364335.patch.04b978cd11f1@nixpkgs.nixlore.dev>
In-Reply-To: <364335@nixpkgs.nixlore.dev>
References: <364335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364335/commits/04b978cd11f1dcec5fb6bf9caf96732f44a517c1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirpstack-fuota-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chirpstack-fuota-server/package.nix b/pkgs/by-name/ch/chirpstack-fuota-server/package.nix
index d811b76c08c1..07308196cdde 100644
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
