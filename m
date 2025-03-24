From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/ne/nextcloud-spreed-signaling/package.nix
Date: Mon, 24 Mar 2025 18:29:53 +0000
Message-ID: <392811.patch.49464e01a18f@nixpkgs.nixlore.dev>
In-Reply-To: <392811@nixpkgs.nixlore.dev>
References: <392811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392811/commits/49464e01a18ff9b049674a6ae8d96f90a9853ec4
X-GitHub-Login: hensoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextcloud-spreed-signaling/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/nextcloud-spreed-signaling/package.nix b/pkgs/by-name/ne/nextcloud-spreed-signaling/package.nix
index 9ff9938677c3..4f47573bf675 100644
--- a/pkgs/by-name/ne/nextcloud-spreed-signaling/package.nix
+++ b/pkgs/by-name/ne/nextcloud-spreed-signaling/package.nix
@@ -6,7 +6,7 @@
 }:
 
 buildGoModule (finalAttrs: {
-  name = "nextcloud-spreed-signaling";
+  pname = "nextcloud-spreed-signaling";
   version = "2.0.3";
 
   src = fetchFromGitHub {
