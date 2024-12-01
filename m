From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] adaptivecpp: add python as build dependency
Date: Sun, 01 Dec 2024 22:22:52 +0000
Message-ID: <360893.patch.aaf28137d4fa@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893/commits/aaf28137d4fabe9482b06e6132d9266962524d67
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/adaptivecpp/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/adaptivecpp/default.nix b/pkgs/development/compilers/adaptivecpp/default.nix
index 6548cd5eedec..6cb32e3e92d2 100644
--- a/pkgs/development/compilers/adaptivecpp/default.nix
+++ b/pkgs/development/compilers/adaptivecpp/default.nix
@@ -52,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
       libxml2
       libffi
       boost
+      python3
       llvmPackages.openmp
       llvmPackages.libclang.dev
       llvmPackages.llvm
