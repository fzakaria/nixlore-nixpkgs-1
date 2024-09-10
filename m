From: "Matteo Pacini" <m@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftlint: 0.56.1 -> 0.57.0
Date: Tue, 10 Sep 2024 23:18:04 +0000
Message-ID: <341117.patch.5d569f0bf31e@nixpkgs.nixlore.dev>
In-Reply-To: <341117@nixpkgs.nixlore.dev>
References: <341117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341117/commits/5d569f0bf31e22170d1ed2effee6c3673ec57a60
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swiftlint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/swiftlint/package.nix b/pkgs/by-name/sw/swiftlint/package.nix
index defd4f4ffc3c..7ea7c372a069 100644
--- a/pkgs/by-name/sw/swiftlint/package.nix
+++ b/pkgs/by-name/sw/swiftlint/package.nix
@@ -7,11 +7,11 @@
 }:
 stdenvNoCC.mkDerivation rec {
   pname = "swiftlint";
-  version = "0.56.1";
+  version = "0.57.0";
 
   src = fetchurl {
     url = "https://github.com/realm/SwiftLint/releases/download/${version}/portable_swiftlint.zip";
-    hash = "sha256-EEOEKwZsLOdSdf24uj1oN6uyY4Ox+HIkClXIJ1d+wpk=";
+    hash = "sha256-m1+5hPze016ryyoQrs8CCbcLjWY3ONMn4Zgh6sReuBA=";
   };
 
   dontPatch = true;
