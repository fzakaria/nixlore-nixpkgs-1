From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixosTests.kanidm: use non deprecated package
Date: Thu, 24 Apr 2025 20:28:56 +0000
Message-ID: <401553.patch.12361457cb1c@nixpkgs.nixlore.dev>
In-Reply-To: <401553@nixpkgs.nixlore.dev>
References: <401553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401553/commits/12361457cb1c4171d999c3fba4f1176e485dbcb0
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kanidm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/kanidm.nix b/nixos/tests/kanidm.nix
index c9fd7bb2a083..dcbabe93cb71 100644
--- a/nixos/tests/kanidm.nix
+++ b/nixos/tests/kanidm.nix
@@ -21,7 +21,7 @@ in
     oddlama
   ];
 
-  _module.args.kanidmPackage = pkgs.lib.mkDefault pkgs.kanidm;
+  _module.args.kanidmPackage = pkgs.lib.mkDefault pkgs.kanidm_1_7;
 
   nodes.server =
     { pkgs, ... }:
