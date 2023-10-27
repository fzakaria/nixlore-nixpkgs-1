From: "Ifiok Jr." <ifiokotung@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feat(solana): update version for installation
Date: Fri, 27 Oct 2023 11:47:01 +0000
Message-ID: <263775.patch.f4472eac04d4@nixpkgs.nixlore.dev>
In-Reply-To: <263775@nixpkgs.nixlore.dev>
References: <263775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263775/commits/f4472eac04d4e5e369560c47fcd85a4e5d099e93
X-GitHub-Login: ifiokjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/solana/default.nix            | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/blockchains/solana/default.nix b/pkgs/applications/blockchains/solana/default.nix
index 0f62b45701d9..403636fa87c2 100644
--- a/pkgs/applications/blockchains/solana/default.nix
+++ b/pkgs/applications/blockchains/solana/default.nix
@@ -12,28 +12,28 @@
 , nix-update-script
 # Taken from https://github.com/solana-labs/solana/blob/master/scripts/cargo-install-all.sh#L84
 , solanaPkgs ? [
-    "solana"
+    "cargo-build-bpf"
+    "cargo-build-sbf"
+    "cargo-test-bpf"
+    "cargo-test-sbf"
+    "rbpf-cli"
     "solana-bench-tps"
+    "solana-dos"
     "solana-faucet"
     "solana-gossip"
+    "solana-install-init"
     "solana-install"
     "solana-keygen"
+    "solana-ledger-tool"
     "solana-log-analyzer"
     "solana-net-shaper"
-    "solana-sys-tuner"
-    "rbpf-cli"
-    "solana-validator"
-    "solana-ledger-tool"
-    "cargo-build-bpf"
-    "cargo-test-bpf"
-    "solana-dos"
-    "solana-install-init"
     "solana-stake-accounts"
     "solana-test-validator"
     "solana-tokens"
+    "solana-validator"
     "solana-watchtower"
-    "cargo-test-sbf"
-    "cargo-build-sbf"
+    "solana"
+
 ] ++ [
     # XXX: Ensure `solana-genesis` is built LAST!
     # See https://github.com/solana-labs/solana/issues/5826
@@ -41,7 +41,7 @@
   ]
 }:
 let
-  version = "1.14.23";
+  version = "1.17.3";
   sha256 = "sha256-NUkkLzLNh8P7PFh/SVtd9JM18w3egDaaK80urGw1SSs=";
   cargoSha256 = "sha256-7t8Quh6T2MzJWEM5Y50CgCyFfx2ZJRAdCpZyyYvJrt4=";
 
