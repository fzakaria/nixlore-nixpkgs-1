From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] rPackages.loon_tourr: fixed build
Date: Wed, 12 Jun 2024 21:26:13 +0000
Message-ID: <319388.patch.d3c936b0b7d8@nixpkgs.nixlore.dev>
In-Reply-To: <319388@nixpkgs.nixlore.dev>
References: <319388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319388/commits/d3c936b0b7d81a783f88a22367b5e041a688e260
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 80df4bbe8dd4..925afa521468 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -826,6 +826,7 @@ let
     "logmult"
     "loon"
     "loon_ggplot"
+    "loon_tourr"
     "LS2Wstat"
     "MareyMap"
     "memgene"
