From: "Ludovico Piero" <lewdovico@gnuweeb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wleave: format with nixfmt
Date: Sun, 09 Feb 2025 17:03:40 +0000
Message-ID: <380673.patch.4bfefba80526@nixpkgs.nixlore.dev>
In-Reply-To: <380673@nixpkgs.nixlore.dev>
References: <380673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380673/commits/4bfefba805262cfb2517764de5106865fb3bc3fa
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ludovico Piero <lewdovico@gnuweeb.org>
---
 pkgs/by-name/wl/wleave/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/wl/wleave/package.nix b/pkgs/by-name/wl/wleave/package.nix
index 9ba22db2ae39..f29345c0afca 100644
--- a/pkgs/by-name/wl/wleave/package.nix
+++ b/pkgs/by-name/wl/wleave/package.nix
@@ -10,7 +10,6 @@
   installShellFiles,
   scdoc,
 }:
-
 rustPlatform.buildRustPackage rec {
   pname = "wleave";
   version = "0.5.1";
