From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envision-unwrapped: 0-unstable-2024-09-06 -> 0-unstable-2024-09-09
Date: Mon, 09 Sep 2024 10:24:47 +0000
Message-ID: <340737.patch.249b7bd0a069@nixpkgs.nixlore.dev>
In-Reply-To: <340737@nixpkgs.nixlore.dev>
References: <340737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340737/commits/249b7bd0a069184f56eee6ac9aa1e6c7ca466c7b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/envision-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/envision-unwrapped/package.nix b/pkgs/by-name/en/envision-unwrapped/package.nix
index 4011c7487c2c..f72410f1f814 100644
--- a/pkgs/by-name/en/envision-unwrapped/package.nix
+++ b/pkgs/by-name/en/envision-unwrapped/package.nix
@@ -31,13 +31,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "envision-unwrapped";
-  version = "0-unstable-2024-09-06";
+  version = "0-unstable-2024-09-09";
 
   src = fetchFromGitLab {
     owner = "gabmus";
     repo = "envision";
-    rev = "849f47a8533bc3fc673afbdd9b32acac3ff26f7d";
-    hash = "sha256-t1+4MXD1s4NW38r3Ht+1OmCAY44MqEPijXdUVKy0rY4=";
+    rev = "f8a18e96f049f2fd51409aac011e1aa09eaac2db";
+    hash = "sha256-ZEczUdFyjgqCisFjgQeYWJ9JQP0/G7cgVpkHwWjNfRQ=";
   };
 
   strictDeps = true;
