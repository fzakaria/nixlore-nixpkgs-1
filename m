From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stardust-xr-flatland: 0-unstable-2024-04-13 -> 0.50.1-unstable-2026-03-01
Date: Sat, 09 Nov 2024 14:25:55 +0000
Message-ID: <354780.patch.df0158b91984@nixpkgs.nixlore.dev>
In-Reply-To: <354780@nixpkgs.nixlore.dev>
References: <354780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354780/commits/df0158b919840addb342fcb002b8f0a16425bcc7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stardust-xr-flatland/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/stardust-xr-flatland/package.nix b/pkgs/by-name/st/stardust-xr-flatland/package.nix
index 18e6eb4136e0..0a0dbeb6b950 100644
--- a/pkgs/by-name/st/stardust-xr-flatland/package.nix
+++ b/pkgs/by-name/st/stardust-xr-flatland/package.nix
@@ -7,18 +7,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stardust-xr-flatland";
-  version = "0-unstable-2024-04-13";
+  version = "0.50.1-unstable-2026-03-01";
 
   src = fetchFromGitHub {
     owner = "stardustxr";
     repo = "flatland";
-    rev = "b3b0f29c4ea1b82c96cf9de507837bf15a5e4c0e";
-    hash = "sha256-m7c6XpmpTM1URuqMG2KqtaWbL2Vt8vJFJtmvq123BmY=";
+    rev = "599c7b11eae996ae02a4706bd281bde19254dfd2";
+    hash = "sha256-CkohNzi3zXG5yW5c++GDZtrUqqpjEQskL8gpOTKNMZc=";
   };
 
   env.STARDUST_RES_PREFIXES = "${finalAttrs.src}/res";
 
-  cargoHash = "sha256-oM4nQUEc3iq1x4uRp8Kw5WtE/L5b6VlLOfElMT9Tk98=";
+  cargoHash = "sha256-QBhIb5RxZh80gY3gj/+6ul3h0Qkptt53Q41+mn81ciY=";
 
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--version=branch" ];
