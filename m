From: "Kiara Grouwstra" <kiara.grouwstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentofu: fix passhthru test
Date: Sun, 08 Dec 2024 14:40:13 +0000
Message-ID: <363239.patch.3e1e93790497@nixpkgs.nixlore.dev>
In-Reply-To: <363239@nixpkgs.nixlore.dev>
References: <363239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363239/commits/3e1e93790497bf15063dab69134f5a93fe3ed336
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/NixOS/nixpkgs/pull/358522#issuecomment-2525345188
---
 pkgs/by-name/op/opentofu/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opentofu/package.nix b/pkgs/by-name/op/opentofu/package.nix
index 9138cd53a823..bc6cae9ae1dd 100644
--- a/pkgs/by-name/op/opentofu/package.nix
+++ b/pkgs/by-name/op/opentofu/package.nix
@@ -81,7 +81,7 @@ let
         terraform {
           required_providers {
             random = {
-              source  = "registry.terraform.io/hashicorp/random"
+              source  = "hashicorp/random"
             }
           }
         }
