From: "Nydragon" <contact@ccnlc.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] microfetch: add notashelf as maintainer
Date: Sat, 17 Aug 2024 09:36:27 +0000
Message-ID: <335331.patch.6d0458f91678@nixpkgs.nixlore.dev>
In-Reply-To: <335331@nixpkgs.nixlore.dev>
References: <335331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335331/commits/6d0458f91678ea5bf5faa1c10de8809635dbc50e
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microfetch/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/microfetch/package.nix b/pkgs/by-name/mi/microfetch/package.nix
index 32f3b142c319..18e8e2546d93 100644
--- a/pkgs/by-name/mi/microfetch/package.nix
+++ b/pkgs/by-name/mi/microfetch/package.nix
@@ -24,7 +24,10 @@ rustPlatform.buildRustPackage rec {
     description = "Microscopic fetch script in Rust, for NixOS systems";
     homepage = "https://github.com/NotAShelf/microfetch";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ nydragon ];
+    maintainers = with lib.maintainers; [
+      nydragon
+      NotAShelf
+    ];
     mainProgram = "microfetch";
     platforms = lib.platforms.linux;
   };
