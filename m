From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rain-bittorrent: 1.13.0 -> 2.0.0
Date: Fri, 20 Dec 2024 15:06:03 +0000
Message-ID: <366845.patch.09a3af9956c1@nixpkgs.nixlore.dev>
In-Reply-To: <366845@nixpkgs.nixlore.dev>
References: <366845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366845/commits/09a3af9956c1e8f765143bc02e07e4f6df23cb74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rain-bittorrent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/rain-bittorrent/package.nix b/pkgs/by-name/ra/rain-bittorrent/package.nix
index 977f38399642..ec1d17857f97 100644
--- a/pkgs/by-name/ra/rain-bittorrent/package.nix
+++ b/pkgs/by-name/ra/rain-bittorrent/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "rain";
-  version = "1.13.0";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "cenkalti";
     repo = "rain";
     rev = "refs/tags/v${version}";
-    hash = "sha256-pz20vhr3idXja7wYIdVr1dosSpqYiQfeho66rqd718I=";
+    hash = "sha256-bn1LblXwYqZxfCuOmnmWo4Q8Ltt7ARnDCyEI7iNuYHU=";
   };
 
-  vendorHash = "sha256-40DK0D9TRJDfrMbBJNpcNzvjKb/uXN/Yz5Bb7oXBh+E=";
+  vendorHash = "sha256-SX686l6fsr3Gm+gyzNUZUSGXwAnxaTvUo/J57N10fmU=";
 
   meta = {
     description = "BitTorrent client and library in Go";
