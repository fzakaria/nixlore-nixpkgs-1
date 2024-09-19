From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envision-unwrapped: 0-unstable-2024-09-09 -> 0-unstable-2024-09-19
Date: Thu, 19 Sep 2024 18:28:37 +0000
Message-ID: <343089.patch.ca4e0e398edc@nixpkgs.nixlore.dev>
In-Reply-To: <343089@nixpkgs.nixlore.dev>
References: <343089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343089/commits/ca4e0e398edca9cb8886603b24e35dbcd8ec0607
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/envision-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/envision-unwrapped/package.nix b/pkgs/by-name/en/envision-unwrapped/package.nix
index f72410f1f814..e5876e5bde85 100644
--- a/pkgs/by-name/en/envision-unwrapped/package.nix
+++ b/pkgs/by-name/en/envision-unwrapped/package.nix
@@ -31,13 +31,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "envision-unwrapped";
-  version = "0-unstable-2024-09-09";
+  version = "0-unstable-2024-09-19";
 
   src = fetchFromGitLab {
     owner = "gabmus";
     repo = "envision";
-    rev = "f8a18e96f049f2fd51409aac011e1aa09eaac2db";
-    hash = "sha256-ZEczUdFyjgqCisFjgQeYWJ9JQP0/G7cgVpkHwWjNfRQ=";
+    rev = "7a02447abc7d51f56e8abf90200fdd442247b442";
+    hash = "sha256-H2CgMgLCHDTQxT3Kc+agqTdRaoX8C6is5q4Z43bfStA=";
   };
 
   strictDeps = true;
