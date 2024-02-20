From: "Quentin JOLY" <quentin.joly@dgfip.finances.gouv.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cilium-cli: 0.15.22 -> 0.15.23
Date: Tue, 20 Feb 2024 16:18:13 +0000
Message-ID: <290219.patch.21139d5cb426@nixpkgs.nixlore.dev>
In-Reply-To: <290219@nixpkgs.nixlore.dev>
References: <290219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290219/commits/21139d5cb426468f75b723dafd85bfcc54b729ac
X-GitHub-Login: qjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/cilium/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/cilium/default.nix b/pkgs/applications/networking/cluster/cilium/default.nix
index 986ed3f09c98..baca4db53bc2 100644
--- a/pkgs/applications/networking/cluster/cilium/default.nix
+++ b/pkgs/applications/networking/cluster/cilium/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "cilium-cli";
-  version = "0.15.22";
+  version = "0.15.23";
 
   src = fetchFromGitHub {
     owner = "cilium";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-tjVrcxWXE/eOeVoXnoBHYXk4rA3QqcWDbK1MRZ+v7uE=";
+    hash = "sha256-M9nxSzRW/BlwfoyGZ4FCqn0favhG0P1yZRsab13n4Gw=";
   };
 
   vendorHash = null;
