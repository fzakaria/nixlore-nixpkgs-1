From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] mihomo-party: 1.5.11 -> 1.5.12
Date: Sat, 09 Nov 2024 21:28:11 +0000
Message-ID: <354854.patch.b5f5e562b9a5@nixpkgs.nixlore.dev>
In-Reply-To: <354854@nixpkgs.nixlore.dev>
References: <354854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354854/commits/b5f5e562b9a5e9a8b253d7e7c43a8c79c07b686c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mihomo-party/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mihomo-party/package.nix b/pkgs/by-name/mi/mihomo-party/package.nix
index bc3348f3c4fe..8c46298a4005 100644
--- a/pkgs/by-name/mi/mihomo-party/package.nix
+++ b/pkgs/by-name/mi/mihomo-party/package.nix
@@ -15,7 +15,7 @@
   libGL,
 }:
 let
-  version = "1.5.11";
+  version = "1.5.12";
   src =
     let
       inherit (stdenv.hostPlatform) system;
@@ -25,8 +25,8 @@ let
         aarch64-linux = "arm64";
       };
       hash = selectSystem {
-        x86_64-linux = "sha256-qZoUSQYpHibj6eCdkM07Tbg7X30rKOU14/sD3uGWK+I=";
-        aarch64-linux = "sha256-5xbaIC9FcMZg4VY1hDZqzjPG2QuCHMfP5wcHL4YHph8=";
+        x86_64-linux = "sha256-1vJ2FcJOcpNyfSm5HyLkexsULBBPlI0AW2jXuhK8khA=";
+        aarch64-linux = "sha256-P+zCO6HxcQJAGIVxOSRga+1Bqtn31mw2v+/EyEDpgF8=";
       };
     in
     fetchurl {
