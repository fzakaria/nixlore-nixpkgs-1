From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usage: 7.5.0 -> 7.6.0
Date: Sat, 12 Dec 2026 00:23:22 +0000
Message-ID: <601099.patch.ec0b452b4535@nixpkgs.nixlore.dev>
In-Reply-To: <601099@nixpkgs.nixlore.dev>
References: <601099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601099/commits/ec0b452b453585b5d397d2a5e20272fdfe5f9d39
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usage/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/us/usage/package.nix b/pkgs/by-name/us/usage/package.nix
index e4772d2752ac..97bea03cf270 100644
--- a/pkgs/by-name/us/usage/package.nix
+++ b/pkgs/by-name/us/usage/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "usage";
-  version = "7.5.0";
+  version = "7.6.0";
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "usage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sH8LJXFL82/6vZ/sTP8C+mTifFhAa6wnw69OFow8k1w=";
+    hash = "sha256-6v0AJHyGintl6lRc+C3iWDyrj/kXO78OiOSNLke9v0s=";
   };
 
-  cargoHash = "sha256-4vWzaV+t7ilqcGWlRuK7AoZ2hWu+hO6v0ccEMAatL3A=";
+  cargoHash = "sha256-vK0KEeErCNfOpGwdgJ8e0BS4E2JgOxY1ZaPn4IqGamw=";
 
   # Upstream's releases ship only the `usage` binary.
   cargoBuildFlags = [
