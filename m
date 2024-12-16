From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vault-medusa: 0.7.2 -> 0.7.3
Date: Mon, 16 Dec 2024 15:32:57 +0000
Message-ID: <365632.patch.3875bfb5b111@nixpkgs.nixlore.dev>
In-Reply-To: <365632@nixpkgs.nixlore.dev>
References: <365632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365632/commits/3875bfb5b111cad1b71748e96fa0b09f2ca70ac7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vault-medusa/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/vault-medusa/package.nix b/pkgs/by-name/va/vault-medusa/package.nix
index 00b599fb4af1..9697eb60bcfa 100644
--- a/pkgs/by-name/va/vault-medusa/package.nix
+++ b/pkgs/by-name/va/vault-medusa/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "vault-medusa";
-  version = "0.7.2";
+  version = "0.7.3";
 
   src = fetchFromGitHub {
     owner = "jonasvinther";
     repo = "medusa";
     rev = "v${version}";
-    sha256 = "sha256-c5ldU54SQQKnKp2xxUiHVOaCRV9ttC24sN8AUMMuWzQ=";
+    sha256 = "sha256-pMCkJMY5KFkNsmv/LFYZrDmrq2G7fw1fl9HEYGAKuIM=";
   };
 
-  vendorHash = "sha256-GdQiPeU5SWZlqWkyk8gU9yVTUQxJlurhY3l1xZXKeJY=";
+  vendorHash = "sha256-+bGuWOFmglvW/qB+6VlOPeoB9lwkikksQPuDKE/2kXw=";
 
   meta = with lib; {
     description = "Cli tool for importing and exporting Hashicorp Vault secrets";
