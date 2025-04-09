From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] micropython: add `meta.mainProgram`
Date: Wed, 09 Apr 2025 11:54:51 +0000
Message-ID: <397343.patch.261253bfa4d2@nixpkgs.nixlore.dev>
In-Reply-To: <397343@nixpkgs.nixlore.dev>
References: <397343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397343/commits/261253bfa4d2c796a28ae5b65a40f19092ceb809
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/micropython/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mi/micropython/package.nix b/pkgs/by-name/mi/micropython/package.nix
index fb75f70d01c8..3a6ca7e7bf40 100644
--- a/pkgs/by-name/mi/micropython/package.nix
+++ b/pkgs/by-name/mi/micropython/package.nix
@@ -85,5 +85,6 @@ stdenv.mkDerivation rec {
       prusnak
       sgo
     ];
+    mainProgram = "micropython";
   };
 }
