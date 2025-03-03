From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alacritty-theme: 0-unstable-2025-02-16 -> 0-unstable-2025-02-20
Date: Mon, 03 Mar 2025 13:31:37 +0000
Message-ID: <386729.patch.cf94bb9b23ed@nixpkgs.nixlore.dev>
In-Reply-To: <386729@nixpkgs.nixlore.dev>
References: <386729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386729/commits/cf94bb9b23edae914fd436b858cf4860cac987d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alacritty-theme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alacritty-theme/package.nix b/pkgs/by-name/al/alacritty-theme/package.nix
index c89b786fb049..bbbe7b650f38 100644
--- a/pkgs/by-name/al/alacritty-theme/package.nix
+++ b/pkgs/by-name/al/alacritty-theme/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation (self: {
   pname = "alacritty-theme";
-  version = "0-unstable-2025-02-16";
+  version = "0-unstable-2025-02-20";
 
   src = fetchFromGitHub {
     owner = "alacritty";
     repo = "alacritty-theme";
-    rev = "082983da8e4811f3a6ddc0c54a161f2a89011c8e";
-    hash = "sha256-FeZdkmYEHihTWWPhvDq257r91L9iVU0heIZXAOp3XQo=";
+    rev = "687675f3f2245c80ff8bfe8180b0eb40dfc0bc86";
+    hash = "sha256-kxOPURbK/tzHSO7eZRCV2l4XOj7BNT5bCTc0Qcifuww=";
     sparseCheckout = [ "themes" ];
   };
 
