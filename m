From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodeinfo: 0.3.2 -> 1.0.0
Date: Wed, 30 Apr 2025 01:04:31 +0000
Message-ID: <402948.patch.6f5ba157c163@nixpkgs.nixlore.dev>
In-Reply-To: <402948@nixpkgs.nixlore.dev>
References: <402948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402948/commits/6f5ba157c163b8ed361b9b25c3efcf929bd32350
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nodeinfo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/nodeinfo/package.nix b/pkgs/by-name/no/nodeinfo/package.nix
index a21a324d92e8..cd76391847a5 100644
--- a/pkgs/by-name/no/nodeinfo/package.nix
+++ b/pkgs/by-name/no/nodeinfo/package.nix
@@ -5,15 +5,15 @@
 }:
 buildGoModule rec {
   pname = "nodeinfo";
-  version = "0.3.2";
-  vendorHash = "sha256-4nHdz/Js8xBUMiH+hH+hSYP25cB4yHbe+QVk0RMqLgc=";
+  version = "1.0.0";
+  vendorHash = "sha256-P0klk3YWa2qprCUNUjiuF+Akxh246WCu4vwUAZmSDCw=";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "thefederationinfo";
     repo = "nodeinfo-go";
     rev = "refs/tags/v${version}";
-    hash = "sha256-NNrMv4AS7ybuJfTgs+p61btSIxo+iMvzH7Y5ct46Dag=";
+    hash = "sha256-XwK3QeVDQMZD5G79XPJTAJyilVgYFVgZORHYTBI0gIQ=";
   };
 
   modRoot = "./cli";
