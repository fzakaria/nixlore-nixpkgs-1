From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] keycloak: add leona as maintainer
Date: Mon, 07 Jul 2025 10:09:26 +0000
Message-ID: <423165.patch.8cfb72867fd0@nixpkgs.nixlore.dev>
In-Reply-To: <423165@nixpkgs.nixlore.dev>
References: <423165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423165/commits/8cfb72867fd04546e5ec435c9512d98d1437f585
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 23ae9368ca0748576a200488b75ae3519836403d)
---
 pkgs/by-name/ke/keycloak/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ke/keycloak/package.nix b/pkgs/by-name/ke/keycloak/package.nix
index eb3c59e51697..ee5e0c3dd75b 100644
--- a/pkgs/by-name/ke/keycloak/package.nix
+++ b/pkgs/by-name/ke/keycloak/package.nix
@@ -101,6 +101,7 @@ stdenv.mkDerivation rec {
       ngerstle
       talyz
       nickcao
+      leona
     ];
   };
 
