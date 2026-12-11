From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] irust: 1.77.1 -> 1.77.2
Date: Fri, 11 Dec 2026 23:55:36 +0000
Message-ID: <601089.patch.4027b527ab8b@nixpkgs.nixlore.dev>
In-Reply-To: <601089@nixpkgs.nixlore.dev>
References: <601089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601089/commits/4027b527ab8b4d16e4c9502638369084edc061f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/irust/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ir/irust/package.nix b/pkgs/by-name/ir/irust/package.nix
index 3b15a5a45dc6..ebd17028436f 100644
--- a/pkgs/by-name/ir/irust/package.nix
+++ b/pkgs/by-name/ir/irust/package.nix
@@ -21,16 +21,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "irust";
-  version = "1.77.1";
+  version = "1.77.2";
 
   src = fetchFromGitHub {
     owner = "sigmaSd";
     repo = "IRust";
     rev = "irust@${finalAttrs.version}";
-    hash = "sha256-wALgAmwpk3jFOyFsieyoeradh0Pyovq7YVh9DqQpyqo=";
+    hash = "sha256-yQbdgvk1yRdr/w4TbquxLJAAH434L5Slaku8YS7KIAk=";
   };
 
-  cargoHash = "sha256-JGuHCKdo2ZbdQipu8UdgJVikE1wQysLtSpX8yFYwMyU=";
+  cargoHash = "sha256-0T5CXLdjERHYCOJKysVwweB2QEBq4JP56AgJbd0bvh8=";
 
   nativeBuildInputs = [ makeWrapper ];
 
