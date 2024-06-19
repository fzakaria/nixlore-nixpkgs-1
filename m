From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.avotrex: fixed build
Date: Wed, 19 Jun 2024 13:11:08 +0000
Message-ID: <321025.patch.34fd38d269fd@nixpkgs.nixlore.dev>
In-Reply-To: <321025@nixpkgs.nixlore.dev>
References: <321025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321025/commits/34fd38d269fd0206617dff4aa563a9a88e5dc839
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index ef32f8b09c17..13c129e5bc54 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -862,6 +862,7 @@ let
     "aroma_affymetrix"
     "aroma_cn"
     "aroma_core"
+    "avotrex"
     "beer"
     "ceramic"
     "connections"
