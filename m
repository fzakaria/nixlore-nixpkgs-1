From: "Vaios K" <jjacke@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clightning: format with treefmt
Date: Thu, 03 Jul 2025 17:12:14 +0000
Message-ID: <422151.patch.ef8ecbaf1362@nixpkgs.nixlore.dev>
In-Reply-To: <422151@nixpkgs.nixlore.dev>
References: <422151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422151/commits/ef8ecbaf13626d2faec2119da98975bd312d60fe
X-GitHub-Login: jjacke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clightning/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/clightning/package.nix b/pkgs/by-name/cl/clightning/package.nix
index 918c9ef02235..1e339bc5481c 100644
--- a/pkgs/by-name/cl/clightning/package.nix
+++ b/pkgs/by-name/cl/clightning/package.nix
@@ -19,7 +19,7 @@
   sqlite,
   zlib,
   jq,
-  libpq
+  libpq,
 }:
 let
   py3 = python3.withPackages (p: [
