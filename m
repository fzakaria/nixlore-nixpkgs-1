From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cloudflare-warp: 2024.12.554 -> 2025.1.861
Date: Tue, 25 Feb 2025 13:11:35 +0000
Message-ID: <385014.patch.df3949d322ae@nixpkgs.nixlore.dev>
In-Reply-To: <385014@nixpkgs.nixlore.dev>
References: <385014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385014/commits/df3949d322ae68c94c57b4a13cf0257a8828834f
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/cloudflare/cloudflare-docs/commit/f416dafb58bbd9d73c3161810cc1996e08d241e7

This diff is generated with following command

```bash
nix-shell ./maintainers/scripts/update.nix --argstr package cloudflare-warp
```
---
 pkgs/by-name/cl/cloudflare-warp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cloudflare-warp/package.nix b/pkgs/by-name/cl/cloudflare-warp/package.nix
index d536f8cb24e9..7ffc5647ff91 100644
--- a/pkgs/by-name/cl/cloudflare-warp/package.nix
+++ b/pkgs/by-name/cl/cloudflare-warp/package.nix
@@ -23,15 +23,15 @@
 }:
 
 let
-  version = "2024.12.554";
+  version = "2025.1.861";
   sources = {
     x86_64-linux = fetchurl {
       url = "https://pkg.cloudflareclient.com/pool/noble/main/c/cloudflare-warp/cloudflare-warp_${version}.0_amd64.deb";
-      hash = "sha256-8FMDVUoAYInXVJ5mwpPpUxECAN8safiHetM03GJTmTg=";
+      hash = "sha256-9Y1mBKS74x1F3OEusqvm7W8RoJnfBHnXTtwbFVfhjc4=";
     };
     aarch64-linux = fetchurl {
       url = "https://pkg.cloudflareclient.com/pool/noble/main/c/cloudflare-warp/cloudflare-warp_${version}.0_arm64.deb";
-      hash = "sha256-FdT7C5ltqCXdVToIFdEgMKVpvCf6PVcvTpvMTCJj5vc=";
+      hash = "sha256-WM9c17t5rJDdGeMP17k/eZx4knLHd+MbkleIF1mNA4A=";
     };
   };
 in
