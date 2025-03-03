From: "Louis FRULEUX" <louis.fruleux1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update cargo-insta 1.40 -> 1.42.2
Date: Mon, 03 Mar 2025 09:27:16 +0000
Message-ID: <386657.patch.e3f8b2f1445a@nixpkgs.nixlore.dev>
In-Reply-To: <386657@nixpkgs.nixlore.dev>
References: <386657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386657/commits/e3f8b2f1445a7f9758186b28aa1d75d8ed4fd381
X-GitHub-Login: bluesheeptoken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-insta/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-insta/package.nix b/pkgs/by-name/ca/cargo-insta/package.nix
index 5106c9d5ec0a..0dd1d589027b 100644
--- a/pkgs/by-name/ca/cargo-insta/package.nix
+++ b/pkgs/by-name/ca/cargo-insta/package.nix
@@ -5,15 +5,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-insta";
-  version = "1.40";
+  version = "1.42.2";
 
   src = fetchFromGitHub {
     owner = "mitsuhiko";
     repo = "insta";
-    rev = "83f33653b687c84823fe6af00806107e1dd4f4b8";
-    hash = "sha256-eau5h75oZpxufTrf0fLHfr+3TIOFXB/kSgHX+o2GtiE=";
+    rev = "e81bae9b7b7f536bd9057158fe5a219facced116";
+    hash = "sha256-5IGp4WuC34wRB7xSiDWzScLvV26yjsdw/LT/7CN9hWc=";
   };
 
+
   useFetchCargoVendor = true;
   cargoHash = "sha256-bRxtkuNtCelcYJkWPMl8xkMuGcbGCxvdz5cCzPUk44k=";
 
