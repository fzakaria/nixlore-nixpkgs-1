From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodeinfo: 0.3.2 -> 1.0.0
Date: Tue, 29 Apr 2025 17:16:37 +0000
Message-ID: <402862.patch.83e510fe7bbf@nixpkgs.nixlore.dev>
In-Reply-To: <402862@nixpkgs.nixlore.dev>
References: <402862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402862/commits/83e510fe7bbfdaabd0b12f7da6823b435eb76610
X-GitHub-Login: 6543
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
