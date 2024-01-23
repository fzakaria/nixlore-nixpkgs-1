From: "Jeremy Kolb" <kjeremy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] arm-none-eabi-gcc-wrapper: add to list-of-shame
Date: Tue, 23 Jan 2024 19:49:02 +0000
Message-ID: <283295.patch.aefe639d87cb@nixpkgs.nixlore.dev>
In-Reply-To: <283295@nixpkgs.nixlore.dev>
References: <283295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283295/commits/aefe639d87cb1d015c9722c3b651437e9212c94b
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index cd1e82cf93fb..c2e5711e272d 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -39,6 +39,7 @@ let
           # shame on you, embedded ARM!
           "arm-none-eabi-stage-final-gcc-wrapper"
           "arm-none-eabi-binutils-wrapper"
+          "arm-none-eabi-gcc-wrapper"
 
           # wasm doesn't care about shamefulness, so I won't bother...
           "rustc-wasm32"
