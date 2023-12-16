From: "David Yamnitsky" <david@yamnitsky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasm-bindgen-cli: remove myself as a maintainer
Date: Sat, 16 Dec 2023 18:42:04 +0000
Message-ID: <274783.patch.75c13bf6aac0@nixpkgs.nixlore.dev>
In-Reply-To: <274783@nixpkgs.nixlore.dev>
References: <274783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274783/commits/75c13bf6aac049d5fec26c07c28389a72c25a30b
X-GitHub-Login: nitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/wasm-bindgen-cli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/wasm-bindgen-cli/default.nix b/pkgs/development/tools/wasm-bindgen-cli/default.nix
index fec8f6c7ad48..63d16bb0c719 100644
--- a/pkgs/development/tools/wasm-bindgen-cli/default.nix
+++ b/pkgs/development/tools/wasm-bindgen-cli/default.nix
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://rustwasm.github.io/docs/wasm-bindgen/";
     license = with licenses; [ asl20 /* or */ mit ];
     description = "Facilitating high-level interactions between wasm modules and JavaScript";
-    maintainers = with maintainers; [ nitsky rizary ];
+    maintainers = with maintainers; [ rizary ];
     mainProgram = "wasm-bindgen";
   };
 }
