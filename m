From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bpftune: unstable-2023-12-20 -> 0-unstable-2024-05-17
Date: Mon, 20 May 2024 19:17:02 +0000
Message-ID: <313205.patch.ffc73a590a71@nixpkgs.nixlore.dev>
In-Reply-To: <313205@nixpkgs.nixlore.dev>
References: <313205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313205/commits/ffc73a590a711f66f713df3fefe06648db844a07
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/oracle/bpftune/compare/0e6bca2e5880fcbaac6478c4042f5f9314e61463...83115c56cf9620fe5669f4a3be67ab779d8f4536
---
 pkgs/os-specific/linux/bpftune/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/bpftune/default.nix b/pkgs/os-specific/linux/bpftune/default.nix
index 517cd04a455d..8747ef3d928f 100644
--- a/pkgs/os-specific/linux/bpftune/default.nix
+++ b/pkgs/os-specific/linux/bpftune/default.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "bpftune";
-  version = "unstable-2023-12-20";
+  version = "0-unstable-2024-05-17";
 
   src = fetchFromGitHub {
     owner = "oracle";
     repo = "bpftune";
-    rev = "0e6bca2e5880fcbaac6478c4042f5f9314e61463";
-    hash = "sha256-y9WQrQb9U5YdzKAR63FzC8V1+jZL027pzAmQPpgM3jM=";
+    rev = "83115c56cf9620fe5669f4a3be67ab779d8f4536";
+    hash = "sha256-er2i7CEUXF3BpWTG//s8C0xfIk5gSVOHB8nE1r7PX78=";
   };
 
   postPatch = ''
