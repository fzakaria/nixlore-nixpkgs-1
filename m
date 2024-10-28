From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] desed: fix hashes
Date: Mon, 28 Oct 2024 11:21:24 +0000
Message-ID: <351866.patch.fd10dcdfb4fd@nixpkgs.nixlore.dev>
In-Reply-To: <351866@nixpkgs.nixlore.dev>
References: <351866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351866/commits/fd10dcdfb4fd3bdb809624c32712ceee51b35c86
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes:

- https://hydra.nixos.org/build/275825253
---
 pkgs/by-name/de/desed/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/desed/package.nix b/pkgs/by-name/de/desed/package.nix
index 03afc5e20090..e7d07164628b 100644
--- a/pkgs/by-name/de/desed/package.nix
+++ b/pkgs/by-name/de/desed/package.nix
@@ -13,10 +13,10 @@ rustPlatform.buildRustPackage rec {
     owner = "SoptikHa2";
     repo = "desed";
     rev = "refs/tags/v${version}";
-    hash = "sha256-FL9w+XdClLBCRp+cLqDzTVj8j9LMUp8jZ6hiG4KvIds=";
+    hash = "sha256-aKkOs8IhnHjoJkXq9ryGn9fN0AmZyVTHbD/Vano+Erw=";
   };
 
-  cargoHash = "sha256-inH8fUpUR0WXYY2JX72evZqVp3GlnGKBBlrbai/fU6U=";
+  cargoHash = "sha256-3bkNirrvBOqIOhxD5xf3XsdaUMWFVT/lnN3gmZQIB9I=";
 
   passthru.updateScript = nix-update-script { };
 
