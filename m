From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] gex: bump version of libgit2
Date: Sun, 12 Jan 2025 02:03:40 +0000
Message-ID: <373096.patch.6b2fda72283e@nixpkgs.nixlore.dev>
In-Reply-To: <373096@nixpkgs.nixlore.dev>
References: <373096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373096/commits/6b2fda72283edd3b593ea7baae0a7694ba66eae2
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gex/package.nix         |  2 +-
 pkgs/by-name/ge/gex/patch-libgit2.patch | 10 +++++-----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ge/gex/package.nix b/pkgs/by-name/ge/gex/package.nix
index 2003ac6fc200..53a20c7308a3 100644
--- a/pkgs/by-name/ge/gex/package.nix
+++ b/pkgs/by-name/ge/gex/package.nix
@@ -41,7 +41,7 @@ rustPlatform.buildRustPackage rec {
   ];
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-LCmc0yYuy51r2wHEzsJMfssCElG1AbnLLWYYnbk0Ddw=";
+  cargoHash = "sha256-4ejtMCuJOwT5bJQZaPQ1OjrB5O70we77yEXk9RmhywE=";
 
   meta = with lib; {
     description = "Git Explorer: cross-platform git workflow improvement tool inspired by Magit";
diff --git a/pkgs/by-name/ge/gex/patch-libgit2.patch b/pkgs/by-name/ge/gex/patch-libgit2.patch
index df7bd7cdff24..d540c71fa456 100644
--- a/pkgs/by-name/ge/gex/patch-libgit2.patch
+++ b/pkgs/by-name/ge/gex/patch-libgit2.patch
@@ -17,10 +17,10 @@ index 5101c2e..0cb59d2 100644
  [[package]]
  name = "git2"
 -version = "0.18.1"
-+version = "0.19.0"
++version = "0.20.0"
  source = "registry+https://github.com/rust-lang/crates.io-index"
 -checksum = "fbf97ba92db08df386e10c8ede66a2a0369bd277090afd8710e19e38de9ec0cd"
-+checksum = "b903b73e45dc0c6c596f2d37eccece7c1c8bb6e4407b001096387c63d0d93724"
++checksum = "3fda788993cc341f69012feba8bf45c0ba4f3291fcc08e214b4d5a7332d88aff"
  dependencies = [
   "bitflags 2.3.3",
   "libc",
@@ -29,10 +29,10 @@ index 5101c2e..0cb59d2 100644
  [[package]]
  name = "libgit2-sys"
 -version = "0.16.1+1.7.1"
-+version = "0.17.0+1.8.1"
++version = "0.18.0+1.9.0"
  source = "registry+https://github.com/rust-lang/crates.io-index"
 -checksum = "f2a2bb3680b094add03bb3732ec520ece34da31a8cd2d633d1389d0f0fb60d0c"
-+checksum = "10472326a8a6477c3c20a64547b0059e4b0d086869eee31e6d7da728a8eb7224"
++checksum = "e1a117465e7e1597e8febea8bb0c410f1c7fb93b1e1cddf34363f8390367ffec"
  dependencies = [
   "cc",
   "libc",
@@ -45,7 +45,7 @@ index 26cef3f..f947945 100644
  crossterm = { version = "0.27.0", features = ["serde"] }
  dirs = "5.0.1"
 -git2 = { version = "0.18.1", default-features = false }
-+git2 = { version = "0.19.0", default-features = false }
++git2 = { version = "0.20.0", default-features = false }
  itertools = "0.11.0"
  nom = "7.1.3"
  paste = "1.0.14"
