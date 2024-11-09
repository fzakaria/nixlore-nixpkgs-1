From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] mihomo-party: 1.5.10 -> 1.5.11
Date: Sat, 09 Nov 2024 21:28:10 +0000
Message-ID: <354854.patch.b73a7881026e@nixpkgs.nixlore.dev>
In-Reply-To: <354854@nixpkgs.nixlore.dev>
References: <354854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354854/commits/b73a7881026ef323b78cb50700db2221f6ce97c9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mihomo-party/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mihomo-party/package.nix b/pkgs/by-name/mi/mihomo-party/package.nix
index 322587f92a44..bc3348f3c4fe 100644
--- a/pkgs/by-name/mi/mihomo-party/package.nix
+++ b/pkgs/by-name/mi/mihomo-party/package.nix
@@ -15,7 +15,7 @@
   libGL,
 }:
 let
-  version = "1.5.10";
+  version = "1.5.11";
   src =
     let
       inherit (stdenv.hostPlatform) system;
@@ -25,8 +25,8 @@ let
         aarch64-linux = "arm64";
       };
       hash = selectSystem {
-        x86_64-linux = "sha256-G3EomRE4hb6qSqFd6WctqBttWJVTpprsEq+V+1jIqEc=";
-        aarch64-linux = "sha256-coWnfTYY97Ga38+WdFMihgitg8WTvwpYdF5CUA12d5A=";
+        x86_64-linux = "sha256-qZoUSQYpHibj6eCdkM07Tbg7X30rKOU14/sD3uGWK+I=";
+        aarch64-linux = "sha256-5xbaIC9FcMZg4VY1hDZqzjPG2QuCHMfP5wcHL4YHph8=";
       };
     in
     fetchurl {
