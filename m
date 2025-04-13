From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] root: uprgade pcre to pcre2
Date: Sun, 13 Apr 2025 14:21:41 +0000
Message-ID: <398383.patch.1a9c4dadfc79@nixpkgs.nixlore.dev>
In-Reply-To: <398383@nixpkgs.nixlore.dev>
References: <398383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398383/commits/1a9c4dadfc79f26776f6b954a90a3fae7a00c518
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/root/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
index dc3321ce0050..4341226d49ed 100644
--- a/pkgs/by-name/ro/root/package.nix
+++ b/pkgs/by-name/ro/root/package.nix
@@ -29,7 +29,7 @@
   xz,
   man,
   openssl,
-  pcre,
+  pcre2,
   nlohmann_json,
   pkg-config,
   procps,
@@ -99,7 +99,7 @@ stdenv.mkDerivation rec {
       patchRcPathCsh
       patchRcPathFish
       patchRcPathPosix
-      pcre
+      pcre2
       python3.pkgs.numpy
       tbb
       xrootd
