From: =?utf-8?q?Lukas_Schl=C3=BCter?= <lukas.schlueter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasm-bindgen-cli: 0.2.92 -> 0.2.93
Date: Thu, 15 Aug 2024 16:59:24 +0000
Message-ID: <334905.patch.69addf43928b@nixpkgs.nixlore.dev>
In-Reply-To: <334905@nixpkgs.nixlore.dev>
References: <334905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334905/commits/69addf43928b4c377613832043fb7dbec01c620f
X-GitHub-Login: lukasschlueter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/wasm-bindgen-cli/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/wasm-bindgen-cli/default.nix b/pkgs/development/tools/wasm-bindgen-cli/default.nix
index 6fce69be410a..3b0a6c1b53eb 100644
--- a/pkgs/development/tools/wasm-bindgen-cli/default.nix
+++ b/pkgs/development/tools/wasm-bindgen-cli/default.nix
@@ -8,9 +8,9 @@
 , stdenv
 , curl
 , Security
-, version ? "0.2.92"
-, hash ? "sha256-1VwY8vQy7soKEgbki4LD+v259751kKxSxmo/gqE6yV0="
-, cargoHash ? "sha256-aACJ+lYNEU8FFBs158G1/JG8sc6Rq080PeKCMnwdpH0="
+, version ? "0.2.93"
+, hash ? "sha256-DDdu5mM3gneraM85pAepBXWn3TMofarVR4NbjMdz3r0="
+, cargoHash ? "sha256-birrg+XABBHHKJxfTKAMSlmTVYLmnmqMDfRnmG6g/YQ="
 }:
 
 rustPlatform.buildRustPackage rec {
