From: "Stefan Mayrhofer" <stefan.mayrhofer@dfm-notlicht.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] walker: 0.12.16 -> 0.12.19
Date: Tue, 01 Apr 2025 09:14:34 +0000
Message-ID: <395124.patch.7eeb573de739@nixpkgs.nixlore.dev>
In-Reply-To: <395124@nixpkgs.nixlore.dev>
References: <395124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395124/commits/7eeb573de739a5786257f8aed663e09475126db6
X-GitHub-Login: Stefichen5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update walker to version 0.12.19
---
 pkgs/by-name/wa/walker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/walker/package.nix b/pkgs/by-name/wa/walker/package.nix
index 0638fef14f46..c8f596c4e730 100644
--- a/pkgs/by-name/wa/walker/package.nix
+++ b/pkgs/by-name/wa/walker/package.nix
@@ -13,13 +13,13 @@
 
 buildGoModule rec {
   pname = "walker";
-  version = "0.12.16";
+  version = "0.12.19";
 
   src = fetchFromGitHub {
     owner = "abenz1267";
     repo = "walker";
     rev = "v${version}";
-    hash = "sha256-llOQyKh9IBaHXIZzHeve+YhDJmg2oOHYrg4UJRGIqLs=";
+    hash = "sha256-XOOYalJ+6V/O/fhC5gEDk2m1yZ2e5DofRRIi8ETHgoQ=";
   };
 
   vendorHash = "sha256-6PPNVnsH1eU4fLcZpxiBoHCzN/TUUxfTfmxDsBDPDKQ=";
