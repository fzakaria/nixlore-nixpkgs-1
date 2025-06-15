From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] departure-mono: 1.422 -> 1.500
Date: Sun, 15 Jun 2025 20:51:40 +0000
Message-ID: <417058.patch.87c8d5f873fc@nixpkgs.nixlore.dev>
In-Reply-To: <417058@nixpkgs.nixlore.dev>
References: <417058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417058/commits/87c8d5f873fc90b68a4bb7399d0de0baee9ed985
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rektdeckard/departure-mono/compare/v1.422...v1.500

Changelog: https://github.com/rektdeckard/departure-mono/releases/tag/v1.500
---
 pkgs/by-name/de/departure-mono/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/de/departure-mono/package.nix b/pkgs/by-name/de/departure-mono/package.nix
index 4da0fb495d77..84b4381e9f53 100644
--- a/pkgs/by-name/de/departure-mono/package.nix
+++ b/pkgs/by-name/de/departure-mono/package.nix
@@ -6,20 +6,20 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "departure-mono";
-  version = "1.422";
+  version = "1.500";
 
   src = fetchzip {
     url = "https://github.com/rektdeckard/departure-mono/releases/download/v${finalAttrs.version}/DepartureMono-${finalAttrs.version}.zip";
     stripRoot = false;
-    hash = "sha256-9CcXd7PLxkzQt0oT/asZO9mowtXtjPBfuKphfGgM/y8=";
+    hash = "sha256-XYL76L266MKqClxfbPn/C6+x/vcs7AD56DtiDmQam2A=";
   };
 
   installPhase = ''
     runHook preInstall
 
-    install -D -m 444 *.otf -t $out/share/fonts/otf
-    install -D -m 444 *.woff -t $out/share/fonts/woff
-    install -D -m 444 *.woff2 -t $out/share/fonts/woff2
+    install -D -m 444 DepartureMono-1.500/*.otf -t $out/share/fonts/otf
+    install -D -m 444 DepartureMono-1.500/*.woff -t $out/share/fonts/woff
+    install -D -m 444 DepartureMono-1.500/*.woff2 -t $out/share/fonts/woff2
 
     runHook postInstall
   '';
