From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vault-unseal: 0.7.1 -> 0.7.2
Date: Thu, 03 Jul 2025 04:36:31 +0000
Message-ID: <421972.patch.fa4ab94658fd@nixpkgs.nixlore.dev>
In-Reply-To: <421972@nixpkgs.nixlore.dev>
References: <421972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421972/commits/fa4ab94658fdac4db21dfaca7e3a111e7d7d72b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vault-unseal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/vault-unseal/package.nix b/pkgs/by-name/va/vault-unseal/package.nix
index 7ac77f289b32..d086e3176cd2 100644
--- a/pkgs/by-name/va/vault-unseal/package.nix
+++ b/pkgs/by-name/va/vault-unseal/package.nix
@@ -5,7 +5,7 @@
 }:
 
 let
-  version = "0.7.1";
+  version = "0.7.2";
 in
 buildGoModule {
   pname = "vault-unseal";
@@ -15,7 +15,7 @@ buildGoModule {
     owner = "lrstanley";
     repo = "vault-unseal";
     rev = "v${version}";
-    hash = "sha256-6beLN+Qw1rXGTEAjUco7xkMzQTFUniJ6pwucDTLKei8=";
+    hash = "sha256-xv33wx/JjvpL9ryyWeZde+a6UPWqYXQcsAxOzmHFAyo=";
   };
 
   vendorHash = "sha256-hhTJB1g35vB5dLOEY7V7V5ma7Zzyq2bo9kk3gpEcEsY=";
