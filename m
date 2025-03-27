From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alacritty-theme: 0-unstable-2025-02-20 -> 0-unstable-2025-03-20
Date: Thu, 27 Mar 2025 10:11:22 +0000
Message-ID: <393672.patch.4141c8113f4c@nixpkgs.nixlore.dev>
In-Reply-To: <393672@nixpkgs.nixlore.dev>
References: <393672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393672/commits/4141c8113f4c7673097a266ab6aef3fd47278577
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alacritty-theme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alacritty-theme/package.nix b/pkgs/by-name/al/alacritty-theme/package.nix
index ad0825d4ec95..5df6dc00cd65 100644
--- a/pkgs/by-name/al/alacritty-theme/package.nix
+++ b/pkgs/by-name/al/alacritty-theme/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation (self: {
   pname = "alacritty-theme";
-  version = "0-unstable-2025-02-20";
+  version = "0-unstable-2025-03-20";
 
   src = fetchFromGitHub {
     owner = "alacritty";
     repo = "alacritty-theme";
-    rev = "687675f3f2245c80ff8bfe8180b0eb40dfc0bc86";
-    hash = "sha256-kxOPURbK/tzHSO7eZRCV2l4XOj7BNT5bCTc0Qcifuww=";
+    rev = "86c578469e2bf784faf6f916883bf48349ff4f6d";
+    hash = "sha256-0phAQvPPiwE7MneaN7XoLZKPgAIDGYf3fYvYUjhbts8=";
     sparseCheckout = [ "themes" ];
   };
 
