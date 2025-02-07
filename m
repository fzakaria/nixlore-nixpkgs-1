From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chroma: 2.8.0 -> 2.15.0
Date: Fri, 07 Feb 2025 20:10:02 +0000
Message-ID: <380184.patch.108d1379650b@nixpkgs.nixlore.dev>
In-Reply-To: <380184@nixpkgs.nixlore.dev>
References: <380184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380184/commits/108d1379650bfca60d5d53715bac7a993c7a1518
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chroma/package.nix | 4 ++--
 pkgs/by-name/ch/chroma/src.json    | 9 +++++----
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ch/chroma/package.nix b/pkgs/by-name/ch/chroma/package.nix
index 379fd6384bdc..20c100d07f31 100644
--- a/pkgs/by-name/ch/chroma/package.nix
+++ b/pkgs/by-name/ch/chroma/package.nix
@@ -10,7 +10,7 @@ in
 
 buildGoModule rec {
   pname = "chroma";
-  version = "2.8.0";
+  version = "2.15.0";
 
   # To update:
   # nix-prefetch-git --rev v${version} https://github.com/alecthomas/chroma.git > src.json
@@ -21,7 +21,7 @@ buildGoModule rec {
     inherit (srcInfo) sha256;
   };
 
-  vendorHash = "sha256-Bol5yMvNYuoVnSjEgf3h6X4CeUooy2Hpdy3SCaNXXOE=";
+  vendorHash = "sha256:14jg809xz647yv6sc8rnnksg2bpnn75panj8a2kdk2v87yrpq2zr";
 
   modRoot = "./cmd/chroma";
 
diff --git a/pkgs/by-name/ch/chroma/src.json b/pkgs/by-name/ch/chroma/src.json
index 8bba14faf188..e9cee45b9f29 100644
--- a/pkgs/by-name/ch/chroma/src.json
+++ b/pkgs/by-name/ch/chroma/src.json
@@ -1,9 +1,10 @@
 {
   "url": "https://github.com/alecthomas/chroma.git",
-  "rev": "e8acfc274c22a76fd38030d2977a2246cd4322b3",
-  "date": "2023-06-30T08:43:39+10:00",
-  "path": "/nix/store/57y15g11dmdy2s6vxrjzl03s03j509gy-chroma",
-  "sha256": "0fdgpi5r0k42qzdn4lxh81ww1zcn9mwfildwrqf1s7crsqmr9dc5",
+  "rev": "009385f9487ee14c8a54e49aaf4331fea0830310",
+  "date": "2024-12-30T09:27:18+11:00",
+  "path": "/nix/store/rr2cj4bmlfw803diwyfpbrpai35gifaw-chroma",
+  "sha256": "088w3aixwfk8s04iyb2mjn3kx5dl3gb9q14jzawabcdy2ar7iijn",
+  "hash": "sha256-VsZ4shK+saW4+pIEnNYbtJU+h5VVLB8J0Gg63qMaHCE=",
   "fetchLFS": false,
   "fetchSubmodules": false,
   "deepClone": false,
