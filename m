From: "Jens Reimann" <ctron@dentrassi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trunk: add ctron as maintainer
Date: Tue, 12 Dec 2023 17:07:37 +0000
Message-ID: <273792.patch.bfbaff18e09c@nixpkgs.nixlore.dev>
In-Reply-To: <273792@nixpkgs.nixlore.dev>
References: <273792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273792/commits/bfbaff18e09cf4614c5ee2e62af87a4470b2a5c7
X-GitHub-Login: ctron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/trunk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/trunk/default.nix b/pkgs/development/tools/trunk/default.nix
index 13352f11c5c9..39662c40edc1 100644
--- a/pkgs/development/tools/trunk/default.nix
+++ b/pkgs/development/tools/trunk/default.nix
@@ -55,7 +55,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/trunk-rs/trunk";
     description = "Build, bundle & ship your Rust WASM application to the web";
     mainProgram = "trunk";
-    maintainers = with maintainers; [ freezeboy ];
+    maintainers = with maintainers; [ freezeboy ctron ];
     license = with licenses; [ asl20 ];
   };
 }
