From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seer: 2.8 -> 2.8.1
Date: Fri, 11 Dec 2026 19:31:55 +0000
Message-ID: <600972.patch.4da8cb753c02@nixpkgs.nixlore.dev>
In-Reply-To: <600972@nixpkgs.nixlore.dev>
References: <600972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600972/commits/4da8cb753c0279dc4fef4b350f1ed2c68bb95673
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/seer/package.nix b/pkgs/by-name/se/seer/package.nix
index 7c603185f9f9..5e9ed85f4a1e 100644
--- a/pkgs/by-name/se/seer/package.nix
+++ b/pkgs/by-name/se/seer/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "seer";
-  version = "2.8";
+  version = "2.8.1";
 
   src = fetchFromGitHub {
     owner = "epasveer";
     repo = "seer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PlIA9N80EfKe7/EXYw3V3att9Qv6VHsm4mNzG2dyq/o=";
+    hash = "sha256-oaatu4Dm5U0BVPHFWeS4tvY7w6d6bk10Qu8UuHCjbOY=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
