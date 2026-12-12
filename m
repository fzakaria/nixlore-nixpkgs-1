From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mihomo: 1.19.34 -> 1.19.35
Date: Sat, 12 Dec 2026 14:13:10 +0000
Message-ID: <601367.patch.e922bd455515@nixpkgs.nixlore.dev>
In-Reply-To: <601367@nixpkgs.nixlore.dev>
References: <601367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601367/commits/e922bd455515bcde816518a2084826377ad8a830
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212141310.GjyOgJrgaNbqSOe1hME-IOB69Gy2nML1FKyzt4L6fVw@z>

---
 pkgs/by-name/mi/mihomo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mihomo/package.nix b/pkgs/by-name/mi/mihomo/package.nix
index cb6c17bb1d0f..d48929d71579 100644
--- a/pkgs/by-name/mi/mihomo/package.nix
+++ b/pkgs/by-name/mi/mihomo/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule rec {
   pname = "mihomo";
-  version = "1.19.34";
+  version = "1.19.35";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ buildGoModule rec {
     owner = "MetaCubeX";
     repo = "mihomo";
     rev = "v${version}";
-    hash = "sha256-5sdl+Zodfvo/qaa5zLlj2PaaFoOf3xFScyRLw5a2Oqo=";
+    hash = "sha256-9qdvpoXf/dfU8UjiHXNicX+l5t5eArSjPpZQI7X7DW0=";
   };
 
-  vendorHash = "sha256-29dWXUPyrlzHIxhss8aYuVmb8Wx4rPyNxjT2mmUI/LI=";
+  vendorHash = "sha256-a1YA0QtLPLDMMoixidqeMQEAlWZjsYKkXxuBJm66tmU=";
 
   excludedPackages = [ "./test" ];
 
