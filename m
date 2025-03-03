From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] rustc: add wasm32v1-none target
Date: Mon, 03 Mar 2025 20:20:39 +0000
Message-ID: <386822.patch.b8de2d206adc@nixpkgs.nixlore.dev>
In-Reply-To: <386822@nixpkgs.nixlore.dev>
References: <386822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386822/commits/b8de2d206adc5f57f254ba3c4b70ae0328a0453d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/rustc.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 6e8dfcc023c9..ffaa711e7cd2 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -161,6 +161,7 @@ stdenv.mkDerivation (finalAttrs: {
           # Other targets that don't need any extra dependencies to build.
           ++ optionals (!fastCross) [
             "wasm32-unknown-unknown"
+            "wasm32v1-none"
             "bpfel-unknown-none"
             "bpfeb-unknown-none"
           ]
