From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rustc: add x86_64-none to cross targets
Date: Wed, 05 Feb 2025 18:34:46 +0000
Message-ID: <379671.patch.1678ec53052b@nixpkgs.nixlore.dev>
In-Reply-To: <379671@nixpkgs.nixlore.dev>
References: <379671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379671/commits/1678ec53052b68742afb928b7a0ba86e61e56b82
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/binary.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
index ac5f6b541402..81da18e471db 100644
--- a/pkgs/development/compilers/rust/binary.nix
+++ b/pkgs/development/compilers/rust/binary.nix
@@ -119,6 +119,7 @@ rec {
         "armv6l-netbsd"
         "mipsel-netbsd"
         "riscv64-netbsd"
+        "x86_64-none"
         "x86_64-redox"
         "wasm32-wasi"
       ];
