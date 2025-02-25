From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yor: 0.1.199 -> 0.1.200
Date: Tue, 25 Feb 2025 13:22:28 +0000
Message-ID: <385018.patch.47c4df7c7deb@nixpkgs.nixlore.dev>
In-Reply-To: <385018@nixpkgs.nixlore.dev>
References: <385018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385018/commits/47c4df7c7debee1fb4cb26ec0f02af9cd694f682
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yo/yor/package.nix b/pkgs/by-name/yo/yor/package.nix
index bfedb9d25a9b..4c6e20ec6116 100644
--- a/pkgs/by-name/yo/yor/package.nix
+++ b/pkgs/by-name/yo/yor/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "yor";
-  version = "0.1.199";
+  version = "0.1.200";
 
   src = fetchFromGitHub {
     owner = "bridgecrewio";
     repo = pname;
     rev = version;
-    hash = "sha256-VQzaSWVf8n7/PHW4d0Vu1LBbPjB7EjvJrDp5w2fbl34=";
+    hash = "sha256-IoQe1/D3Sl1y76dXH0CuwU6/LBC6n6or9vsysHhDeeg=";
   };
 
   vendorHash = "sha256-uT/jGD4hDVes4h+mlSIT2p+C9TjxnUWsmKv9haPjjLc=";
