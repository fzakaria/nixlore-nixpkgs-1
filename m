From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-pgrx: 0.11.2 -> 0.12.7
Date: Mon, 08 Apr 2024 18:15:24 +0000
Message-ID: <302630.patch.c6a50f281dc7@nixpkgs.nixlore.dev>
In-Reply-To: <302630@nixpkgs.nixlore.dev>
References: <302630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302630/commits/c6a50f281dc71a50262efc5fed96b964f29fd42b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-pgrx/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-pgrx/default.nix b/pkgs/development/tools/rust/cargo-pgrx/default.nix
index 93010928ddc6..05c63216a6d2 100644
--- a/pkgs/development/tools/rust/cargo-pgrx/default.nix
+++ b/pkgs/development/tools/rust/cargo-pgrx/default.nix
@@ -61,9 +61,9 @@ in
   };
 
   cargo-pgrx_0_11_2 = generic {
-    version = "0.11.2";
-    hash = "sha256-8NlpMDFaltTIA8G4JioYm8LaPJ2RGKH5o6sd6lBHmmM=";
-    cargoHash = "sha256-qTb3JV3u42EilaK2jP9oa5D09mkuHyRbGGRs9Rg4TzI=";
+    version = "0.12.7";
+    hash = "sha256-Ne5Kq39zIOkhsuEYb3V7JVpofXcHWkt5a9Syy1Sv+u0=";
+    cargoHash = "sha256-CTK8YiKiExKB+iue9zO2WIqylIpL9GlAUOOkOy7h2c4=";
   };
 
   cargo-pgrx_0_11_3 = generic {
