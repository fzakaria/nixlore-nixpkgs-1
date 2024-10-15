From: "j.r" <j.r@jugendhacker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gotosocial: 0.16.0 -> 0.17.0
Date: Tue, 15 Oct 2024 11:05:56 +0000
Message-ID: <348762.patch.a1b287f88d95@nixpkgs.nixlore.dev>
In-Reply-To: <348762@nixpkgs.nixlore.dev>
References: <348762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348762/commits/a1b287f88d9555b5abb136552c61a985c0409a62
X-GitHub-Login: jugendhacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/gotosocial/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/gotosocial/default.nix b/pkgs/servers/gotosocial/default.nix
index 34d9abbbe76d..0317a7896a87 100644
--- a/pkgs/servers/gotosocial/default.nix
+++ b/pkgs/servers/gotosocial/default.nix
@@ -8,11 +8,11 @@ let
   owner = "superseriousbusiness";
   repo = "gotosocial";
 
-  version = "0.16.0";
+  version = "0.17.0";
 
   web-assets = fetchurl {
     url = "https://github.com/${owner}/${repo}/releases/download/v${version}/${repo}_${version}_web-assets.tar.gz";
-    hash = "sha256-aZQpd5KvoZvXEMVzGbWrtGsc+P1JStjZ6U5mX6q7Vb0=";
+    hash = "sha256-ASqPIf98qdnkh3j72ifQN3mWnzNCTRcUegmrStvQ08Q=";
   };
 in
 buildGoModule rec {
@@ -22,7 +22,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     inherit owner repo;
     rev = "refs/tags/v${version}";
-    hash = "sha256-QoG09+jmq5e5vxDVtkhY35098W/9B1HsYTuUnz43LV4=";
+    hash = "sha256-uyqP3zhjcXKejGFAwZoTn2kY8IpX0QAAXNzb1VG6ve8=";
   };
 
   vendorHash = null;
