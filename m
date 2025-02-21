From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustc: add wasm32v1-none target
Date: Fri, 21 Feb 2025 09:48:54 +0000
Message-ID: <383875.patch.d8cb5dd5ffde@nixpkgs.nixlore.dev>
In-Reply-To: <383875@nixpkgs.nixlore.dev>
References: <383875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383875/commits/d8cb5dd5ffde35b6e479cff6ac90255fc8be952f
X-GitHub-Login: andresilva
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
