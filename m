From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] tezos-rust-libs: set meta
Date: Thu, 19 Sep 2024 03:43:30 +0000
Message-ID: <342949.patch.731a66d13bde@nixpkgs.nixlore.dev>
In-Reply-To: <342949@nixpkgs.nixlore.dev>
References: <342949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342949/commits/731a66d13bdefb5aac8e17514b3c13978af06d5d
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

recovered from 3584ce2fa914cd85da2b89a75d3fd4fe4ba575da
---
 pkgs/development/libraries/tezos-rust-libs/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/tezos-rust-libs/default.nix b/pkgs/development/libraries/tezos-rust-libs/default.nix
index fb729caa1027..7469b5fab223 100644
--- a/pkgs/development/libraries/tezos-rust-libs/default.nix
+++ b/pkgs/development/libraries/tezos-rust-libs/default.nix
@@ -48,4 +48,11 @@ stdenv.mkDerivation rec {
   '';
 
   cargoVendorDir = "./vendor";
+
+  meta = {
+    homepage = "https://gitlab.com/tezos/tezos-rust-libs";
+    description = "Tezos: all rust dependencies and their dependencies";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.ulrikstrid ];
+  };
 }
