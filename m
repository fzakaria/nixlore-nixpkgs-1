From: "nichtsundniemand" <rufus.schaefing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cue: 0.11.2 -> 0.12.0
Date: Fri, 31 Jan 2025 22:35:38 +0000
Message-ID: <378363.patch.e7588bdcf3d0@nixpkgs.nixlore.dev>
In-Reply-To: <378363@nixpkgs.nixlore.dev>
References: <378363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378363/commits/e7588bdcf3d006f2550ee3da4829813789faa147
X-GitHub-Login: nichtsundniemand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cue/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cu/cue/package.nix b/pkgs/by-name/cu/cue/package.nix
index 202ce48cb5c5..68d542b3b514 100644
--- a/pkgs/by-name/cu/cue/package.nix
+++ b/pkgs/by-name/cu/cue/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule rec {
   pname = "cue";
-  version = "0.11.2";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "cue-lang";
     repo = "cue";
     rev = "v${version}";
-    hash = "sha256-OSsDgwjtjQw5YRuXi1K/HQtHyLh1aHtYDlQDAtdYeZM=";
+    hash = "sha256-/2oVu1zij+8/qdDl4gApsNqdKwb1O7q5Xcdc3/djGn8=";
   };
 
-  vendorHash = "sha256-jl8TR1kxame30l7DkfOEioWA9wK/ACTNofiTi++vjuI=";
+  vendorHash = "sha256-vkfXT8mAomQml/kQRb2VIi+D+jpc0qgE2AsJ8jK6LRQ=";
 
   subPackages = [ "cmd/*" ];
 
