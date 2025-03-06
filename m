From: "Bert Proesmans" <bert.proesmans@e-powerinternational.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Windmill 1.473.1 -> 1.474.0
Date: Thu, 06 Mar 2025 16:04:14 +0000
Message-ID: <387629.patch.e3e6db3de963@nixpkgs.nixlore.dev>
In-Reply-To: <387629@nixpkgs.nixlore.dev>
References: <387629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387629/commits/e3e6db3de963184dbcb046b091afcf82c1fe612c
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windmill/Cargo.lock  | 96 ++++++++++++++--------------
 pkgs/by-name/wi/windmill/package.nix |  6 +-
 2 files changed, 51 insertions(+), 51 deletions(-)

diff --git a/pkgs/by-name/wi/windmill/Cargo.lock b/pkgs/by-name/wi/windmill/Cargo.lock
index ad874e8ee242..7772b5172cd4 100644
--- a/pkgs/by-name/wi/windmill/Cargo.lock
+++ b/pkgs/by-name/wi/windmill/Cargo.lock
@@ -1273,7 +1273,7 @@ dependencies = [
  "lazy_static",
  "lazycell",
  "log",
- "prettyplease 0.2.29",
+ "prettyplease 0.2.30",
  "proc-macro2",
  "quote",
  "regex",
@@ -1294,7 +1294,7 @@ dependencies = [
  "clang-sys",
  "itertools 0.13.0",
  "log",
- "prettyplease 0.2.29",
+ "prettyplease 0.2.30",
  "proc-macro2",
  "quote",
  "regex",
@@ -1767,7 +1767,7 @@ version = "9.0.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "e11c675378efb449ed3ce8de78d75d0d80542fc98487c26aba28eb3b82feac72"
 dependencies = [
- "semver 1.0.25",
+ "semver 1.0.26",
  "serde",
  "toml 0.7.8",
  "url",
@@ -6355,9 +6355,9 @@ dependencies = [
 
 [[package]]
 name = "itoa"
-version = "1.0.14"
+version = "1.0.15"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "d75a2a4b1b190afb6f5425f10f6a8f959d2ea0b9c2b1d79553551850539e4674"
+checksum = "4a5f13b858c8d314ee3e8f639011f7ccefe71f97f96e50151fb991f267928e2c"
 
 [[package]]
 name = "jni-sys"
@@ -8569,9 +8569,9 @@ dependencies = [
 
 [[package]]
 name = "prettyplease"
-version = "0.2.29"
+version = "0.2.30"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "6924ced06e1f7dfe3fa48d57b9f74f55d8915f5036121bef647ef4b204895fac"
+checksum = "f1ccf34da56fc294e7d4ccf69a85992b7dfb826b7cf57bac6a70bba3494cc08a"
 dependencies = [
  "proc-macro2",
  "syn 2.0.99",
@@ -8793,7 +8793,7 @@ dependencies = [
  "multimap",
  "once_cell",
  "petgraph 0.7.1",
- "prettyplease 0.2.29",
+ "prettyplease 0.2.30",
  "prost",
  "prost-types",
  "regex",
@@ -9645,7 +9645,7 @@ version = "0.4.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "cfcb3a22ef46e85b45de6ee7e79d063319ebb6594faafcf1c225ea92ab6e9b92"
 dependencies = [
- "semver 1.0.25",
+ "semver 1.0.26",
 ]
 
 [[package]]
@@ -9866,9 +9866,9 @@ dependencies = [
 
 [[package]]
 name = "rustversion"
-version = "1.0.19"
+version = "1.0.20"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "f7c45b9784283f1b2e7fb61b42047c2fd678ef0960d4f6f1eba131594cc369d4"
+checksum = "eded382c5f5f786b989652c49544c4877d9f015cc22e145a5ea8ea66c2921cd2"
 
 [[package]]
 name = "rustyline"
@@ -9894,9 +9894,9 @@ dependencies = [
 
 [[package]]
 name = "ryu"
-version = "1.0.19"
+version = "1.0.20"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "6ea1a2d0a644769cc99faa24c3ad26b379b786fe7c36fd3c546254801650e6dd"
+checksum = "28d3b2b1366ec20994f1fd18c3c594f05c5dd4bc44d8bb0c1c632c8d6829481f"
 
 [[package]]
 name = "ryu-js"
@@ -10112,9 +10112,9 @@ dependencies = [
 
 [[package]]
 name = "semver"
-version = "1.0.25"
+version = "1.0.26"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "f79dfe2d285b0488816f30e700a7438c5a73d816b5b7d3ac72fbc48b0d185e03"
+checksum = "56e6fa9c48d24d85fb3de5ad847117517440f6beceb7798af16b4a87d616b8d0"
 dependencies = [
  "serde",
 ]
@@ -10127,9 +10127,9 @@ checksum = "388a1df253eca08550bef6c72392cfe7c30914bf41df5269b68cbd6ff8f570a3"
 
 [[package]]
 name = "seq-macro"
-version = "0.3.5"
+version = "0.3.6"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "a3f0bf26fd526d2a95683cd0f87bf103b8539e2ca1ef48ce002d67aad59aa0b4"
+checksum = "1bc711410fbe7399f390ca1c3b60ad0f53f80e95c5eb935e52268a0e2cd49acc"
 
 [[package]]
 name = "serde"
@@ -10269,9 +10269,9 @@ dependencies = [
 
 [[package]]
 name = "serde_repr"
-version = "0.1.19"
+version = "0.1.20"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "6c64451ba24fc7a6a2d60fc75dd9c83c90903b19028d4eff35e88fc1e86564e9"
+checksum = "175ee3e80ae9982737ca543e96133087cbd9a485eecc3bc4de9c1a37b47ea59c"
 dependencies = [
  "proc-macro2",
  "quote",
@@ -12375,7 +12375,7 @@ dependencies = [
  "home",
  "once_cell",
  "regex",
- "semver 1.0.25",
+ "semver 1.0.26",
  "walkdir",
 ]
 
@@ -12849,9 +12849,9 @@ checksum = "2f322b60f6b9736017344fa0635d64be2f458fbc04eef65f6be22976dd1ffd5b"
 
 [[package]]
 name = "unicode-ident"
-version = "1.0.17"
+version = "1.0.18"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "00e2473a93778eb0bad35909dff6a10d28e63f792f16ed15e404fca9d5eeedbe"
+checksum = "5a5f39404a5da50712a4c1eecf25e90dd62b613502b7e925fd4e4d19b5c96512"
 
 [[package]]
 name = "unicode-normalization"
@@ -13497,7 +13497,7 @@ checksum = "712e227841d057c1ee1cd2fb22fa7e5a5461ae8e48fa2ca79ec42cfc1931183f"
 
 [[package]]
 name = "windmill"
-version = "1.473.1"
+version = "1.474.0"
 dependencies = [
  "anyhow",
  "axum",
@@ -13540,7 +13540,7 @@ dependencies = [
 
 [[package]]
 name = "windmill-api"
-version = "1.473.1"
+version = "1.474.0"
 dependencies = [
  "anyhow",
  "argon2",
@@ -13636,7 +13636,7 @@ dependencies = [
 
 [[package]]
 name = "windmill-api-client"
-version = "1.473.1"
+version = "1.474.0"
 dependencies = [
  "base64 0.22.1",
  "chrono",
@@ -13654,7 +13654,7 @@ dependencies = [
 
 [[package]]
 name = "windmill-audit"
-version = "1.473.1"
+version = "1.474.0"
 dependencies = [
  "chrono",
  "serde",
@@ -13667,7 +13667,7 @@ dependencies = [
 
 [[package]]
 name = "windmill-autoscaling"
-version = "1.473.1"
+version = "1.474.0"
 dependencies = [
  "anyhow",
  "serde",
@@ -13681,7 +13681,7 @@ dependencies = [
 
 [[package]]
 name = "windmill-common"
-version = "1.473.1"
+version = "1.474.0"
 dependencies = [
  "anyhow",
  "async-stream",
@@ -13721,7 +13721,7 @@ dependencies = [
  "rand 0.9.0",
  "regex",
  "reqwest 0.12.12",
- "semver 1.0.25",
+ "semver 1.0.26",
  "serde",
  "serde_json",
  "sha2 0.10.8",
@@ -13742,7 +13742,7 @@ dependencies = [
 
 [[package]]
 name = "windmill-git-sync"
-version = "1.473.1"
+version = "1.474.0"
 dependencies = [
  "regex",
  "serde",
@@ -13756,7 +13756,7 @@ dependencies = [
 
 [[package]]
 name = "windmill-indexer"
-version = "1.473.1"
+version = "1.474.0"
 dependencies = [
  "anyhow",
  "bytes",
@@ -13779,7 +13779,7 @@ dependencies = [
 
 [[package]]
 name = "windmill-macros"
-version = "1.473.1"
+version = "1.474.0"
 dependencies = [
  "itertools 0.14.0",
  "lazy_static",
@@ -13791,7 +13791,7 @@ dependencies = [
 
 [[package]]
 name = "windmill-parser"
-version = "1.473.1"
+version = "1.474.0"
 dependencies = [
  "convert_case 0.6.0",
  "serde",
@@ -13800,7 +13800,7 @@ dependencies = [
 
 [[package]]
 name = "windmill-parser-bash"
-version = "1.473.1"
+version = "1.474.0"
 dependencies = [
  "anyhow",
  "lazy_static",
@@ -13812,7 +13812,7 @@ dependencies = [
 
 [[package]]
 name = "windmill-parser-csharp"
-version = "1.473.1"
+version = "1.474.0"
 dependencies = [
  "anyhow",
  "serde_json",
@@ -13824,7 +13824,7 @@ dependencies = [
 
 [[package]]
 name = "windmill-parser-go"
-version = "1.473.1"
+version = "1.474.0"
 dependencies = [
  "anyhow",
  "gosyn",
@@ -13836,7 +13836,7 @@ dependencies = [
 
 [[package]]
 name = "windmill-parser-graphql"
-version = "1.473.1"
+version = "1.474.0"
 dependencies = [
  "anyhow",
  "lazy_static",
@@ -13848,7 +13848,7 @@ dependencies = [
 
 [[package]]
 name = "windmill-parser-php"
-version = "1.473.1"
+version = "1.474.0"
 dependencies = [
  "anyhow",
  "itertools 0.14.0",
@@ -13859,7 +13859,7 @@ dependencies = [
 
 [[package]]
 name = "windmill-parser-py"
-version = "1.473.1"
+version = "1.474.0"
 dependencies = [
  "anyhow",
  "itertools 0.14.0",
@@ -13870,7 +13870,7 @@ dependencies = [
 
 [[package]]
 name = "windmill-parser-py-imports"
-version = "1.473.1"
+version = "1.474.0"
 dependencies = [
  "anyhow",
  "async-recursion",
@@ -13890,7 +13890,7 @@ dependencies = [
 
 [[package]]
 name = "windmill-parser-rust"
-version = "1.473.1"
+version = "1.474.0"
 dependencies = [
  "anyhow",
  "convert_case 0.6.0",
@@ -13907,7 +13907,7 @@ dependencies = [
 
 [[package]]
 name = "windmill-parser-sql"
-version = "1.473.1"
+version = "1.474.0"
 dependencies = [
  "anyhow",
  "lazy_static",
@@ -13919,7 +13919,7 @@ dependencies = [
 
 [[package]]
 name = "windmill-parser-ts"
-version = "1.473.1"
+version = "1.474.0"
 dependencies = [
  "anyhow",
  "lazy_static",
@@ -13937,7 +13937,7 @@ dependencies = [
 
 [[package]]
 name = "windmill-parser-wasm"
-version = "1.473.1"
+version = "1.474.0"
 dependencies = [
  "anyhow",
  "getrandom 0.2.15",
@@ -13959,7 +13959,7 @@ dependencies = [
 
 [[package]]
 name = "windmill-parser-yaml"
-version = "1.473.1"
+version = "1.474.0"
 dependencies = [
  "anyhow",
  "serde_json",
@@ -13969,7 +13969,7 @@ dependencies = [
 
 [[package]]
 name = "windmill-queue"
-version = "1.473.1"
+version = "1.474.0"
 dependencies = [
  "anyhow",
  "async-recursion",
@@ -14002,7 +14002,7 @@ dependencies = [
 
 [[package]]
 name = "windmill-sql-datatype-parser-wasm"
-version = "1.473.1"
+version = "1.474.0"
 dependencies = [
  "wasm-bindgen",
  "wasm-bindgen-test",
@@ -14012,7 +14012,7 @@ dependencies = [
 
 [[package]]
 name = "windmill-worker"
-version = "1.473.1"
+version = "1.474.0"
 dependencies = [
  "anyhow",
  "async-recursion",
diff --git a/pkgs/by-name/wi/windmill/package.nix b/pkgs/by-name/wi/windmill/package.nix
index b480d0500a86..47d9fea138a2 100644
--- a/pkgs/by-name/wi/windmill/package.nix
+++ b/pkgs/by-name/wi/windmill/package.nix
@@ -48,13 +48,13 @@
 
 let
   pname = "windmill";
-  version = "1.473.1";
+  version = "1.474.0";
 
   src = fetchFromGitHub {
     owner = "windmill-labs";
     repo = "windmill";
     rev = "v${version}";
-    hash = "sha256-JhgqBXiX0ClEQZkWl7YBsBlQHk2Jp4jIdHy5CDvdoAM=";
+    hash = "sha256-9BtItmqyW4NbG4istssAYn4CWlfYAv33CE1enL+5LtE=";
   };
 in
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -189,7 +189,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     sourceRoot = "${src.name}/frontend";
 
-    npmDepsHash = "sha256-mNXWBNRY56w/y4ZPG99COLsLLwGJW7UbT7pDymV5mNE=";
+    npmDepsHash = "sha256-liWoAgAIgU8+J1x2mR7bGl9MOpCuGIf0Qa1nEouFnBU=";
 
     # without these you get a
     # FATAL ERROR: Ineffective mark-compacts near heap limit Allocation failed - JavaScript heap out of memory
