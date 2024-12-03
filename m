From: "Jules Aguillon" <jules@j3s.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlformat_0_26_2: Build on the latest compiler
Date: Tue, 03 Dec 2024 09:57:40 +0000
Message-ID: <361404.patch.9e41d2b6ac0b@nixpkgs.nixlore.dev>
In-Reply-To: <361404@nixpkgs.nixlore.dev>
References: <361404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361404/commits/9e41d2b6ac0bf6a5976a579d45e990e31aad6505
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f0e2dbe2c22b..9bbaa3b6abb8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6794,8 +6794,11 @@ with pkgs;
   inherit (ocaml-ng.ocamlPackages_4_14)
     ocamlformat_0_19_0 ocamlformat_0_20_0 ocamlformat_0_20_1 ocamlformat_0_21_0
     ocamlformat_0_22_4 ocamlformat_0_23_0 ocamlformat_0_24_1 ocamlformat_0_25_1
-    ocamlformat_0_26_0 ocamlformat_0_26_1 ocamlformat_0_26_2
-    ocamlformat; # latest version
+    ocamlformat_0_26_0 ocamlformat_0_26_1;
+
+  inherit (ocamlPackages)
+    ocamlformat # latest version
+    ocamlformat_0_26_2;
 
   inherit (ocamlPackages) odig;
 
