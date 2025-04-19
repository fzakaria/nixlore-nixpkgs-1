From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust: add loongarch64-linux platforms
Date: Sat, 19 Apr 2025 06:04:22 +0000
Message-ID: <399972.patch.81c1b5e386b8@nixpkgs.nixlore.dev>
In-Reply-To: <399972@nixpkgs.nixlore.dev>
References: <399972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399972/commits/81c1b5e386b8f7fb00784eb73478764912eeee37
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/1_86.nix        | 2 ++
 pkgs/development/compilers/rust/print-hashes.sh | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/rust/1_86.nix b/pkgs/development/compilers/rust/1_86.nix
index be65cf619e9d..d049de2224b8 100644
--- a/pkgs/development/compilers/rust/1_86.nix
+++ b/pkgs/development/compilers/rust/1_86.nix
@@ -130,6 +130,8 @@ import ./default.nix
       powerpc64le-unknown-linux-gnu = "9b104428e2b0377dbdb9dc094eb4d9f4893ada0b80d2b315f0c4ea2135ed9007";
       riscv64gc-unknown-linux-gnu = "b74cd0bf5ddeb759cd75fb4d7f3f90972dbab6e77569484491ab7ecf073558a8";
       s390x-unknown-linux-gnu = "721121bcb8f96b98942289f627f9054ded92215c391d48f459527d4b0c63114f";
+      loongarch64-unknown-linux-gnu = "0e7827b14c77ce3ede5ba414de9806b52c655940f95fddd3e07873b8fe46c8bf";
+      loongarch64-unknown-linux-musl = "d769fb639a9116c77d5b35cb0abe4fd3bc85b6d578fe7e4440c218530e32e1cf";
       x86_64-unknown-freebsd = "fc424d582cd45df010f3b3ff76768f6c87942002421f8896daf7e3989a8f72b4";
     };
 
diff --git a/pkgs/development/compilers/rust/print-hashes.sh b/pkgs/development/compilers/rust/print-hashes.sh
index e2ff6a815227..342b5c110704 100755
--- a/pkgs/development/compilers/rust/print-hashes.sh
+++ b/pkgs/development/compilers/rust/print-hashes.sh
@@ -20,6 +20,8 @@ PLATFORMS=(
   powerpc64le-unknown-linux-gnu
   riscv64gc-unknown-linux-gnu
   s390x-unknown-linux-gnu
+  loongarch64-unknown-linux-gnu
+  loongarch64-unknown-linux-musl
   x86_64-unknown-freebsd
 )
 BASEURL=https://static.rust-lang.org/dist
