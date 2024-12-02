From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rav1e: removed unused cargo patch
Date: Mon, 02 Dec 2024 07:25:38 +0000
Message-ID: <360999.patch.9c1453889c82@nixpkgs.nixlore.dev>
In-Reply-To: <360999@nixpkgs.nixlore.dev>
References: <360999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360999/commits/9c1453889c82f0a86cfe748b2a2b49c8c9680d0a
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rav1e/update-built.diff | 40 -------------------------
 1 file changed, 40 deletions(-)
 delete mode 100644 pkgs/by-name/ra/rav1e/update-built.diff

diff --git a/pkgs/by-name/ra/rav1e/update-built.diff b/pkgs/by-name/ra/rav1e/update-built.diff
deleted file mode 100644
index 3b2a027545d9..000000000000
--- a/pkgs/by-name/ra/rav1e/update-built.diff
+++ /dev/null
@@ -1,40 +0,0 @@
-diff --git a/Cargo.lock b/Cargo.lock
-index 6825377..8512eba 100644
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -242,9 +242,9 @@ dependencies = [
- 
- [[package]]
- name = "built"
--version = "0.7.1"
-+version = "0.7.5"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "38d17f4d6e4dc36d1a02fbedc2753a096848e7c1b0772f7654eab8e2c927dd53"
-+checksum = "c360505aed52b7ec96a3636c3f039d99103c37d1d9b4f7a8c743d3ea9ffcd03b"
- dependencies = [
-  "git2",
- ]
-@@ -633,9 +633,9 @@ checksum = "4271d37baee1b8c7e4b708028c57d816cf9d2434acb33a549475f78c181f6253"
- 
- [[package]]
- name = "git2"
--version = "0.18.1"
-+version = "0.19.0"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "fbf97ba92db08df386e10c8ede66a2a0369bd277090afd8710e19e38de9ec0cd"
-+checksum = "b903b73e45dc0c6c596f2d37eccece7c1c8bb6e4407b001096387c63d0d93724"
- dependencies = [
-  "bitflags 2.4.1",
-  "libc",
-@@ -845,9 +845,9 @@ dependencies = [
- 
- [[package]]
- name = "libgit2-sys"
--version = "0.16.1+1.7.1"
-+version = "0.17.0+1.8.1"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "f2a2bb3680b094add03bb3732ec520ece34da31a8cd2d633d1389d0f0fb60d0c"
-+checksum = "10472326a8a6477c3c20a64547b0059e4b0d086869eee31e6d7da728a8eb7224"
- dependencies = [
-  "cc",
-  "libc",
