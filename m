From: "Jan Kremer" <mail@jankremer.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] markdown-oxide: Update Cargo.lock
Date: Mon, 22 Jul 2024 08:16:47 +0000
Message-ID: <329100.patch.6e4a58399bd2@nixpkgs.nixlore.dev>
In-Reply-To: <329100@nixpkgs.nixlore.dev>
References: <329100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329100/commits/6e4a58399bd2a69cfb6b07aa9c6d920b9beef961
X-GitHub-Login: jukremer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/markdown-oxide/Cargo.lock | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/markdown-oxide/Cargo.lock b/pkgs/by-name/ma/markdown-oxide/Cargo.lock
index 74fc34f93894..d470c04dbb77 100644
--- a/pkgs/by-name/ma/markdown-oxide/Cargo.lock
+++ b/pkgs/by-name/ma/markdown-oxide/Cargo.lock
@@ -433,6 +433,17 @@ dependencies = [
  "slab",
 ]
 
+[[package]]
+name = "fuzzydate"
+version = "0.2.2"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "7265f35cc1f40c655aad829323a1daef5f21fd38904f6ed9bd5ec3df3cbd851c"
+dependencies = [
+ "chrono",
+ "lazy_static",
+ "thiserror",
+]
+
 [[package]]
 name = "generic-array"
 version = "0.14.7"
@@ -625,11 +636,12 @@ dependencies = [
 
 [[package]]
 name = "markdown-oxide"
-version = "0.1.0"
+version = "0.22.0"
 dependencies = [
  "anyhow",
  "chrono",
  "config",
+ "fuzzydate",
  "indexmap",
  "itertools",
  "nanoid",
