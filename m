From: "TudbuT" <forge-public@mail.tudbut.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spl: 0.4.1 -> 0.4.2
Date: Mon, 02 Dec 2024 21:32:22 +0000
Message-ID: <361226.patch.6a4a92acc16c@nixpkgs.nixlore.dev>
In-Reply-To: <361226@nixpkgs.nixlore.dev>
References: <361226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361226/commits/6a4a92acc16c85eefb09423ba4fac16c9cc23733
X-GitHub-Login: TudbuT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spl/package.nix b/pkgs/by-name/sp/spl/package.nix
index 1d5e1401bff7..43b6e24a9b8f 100644
--- a/pkgs/by-name/sp/spl/package.nix
+++ b/pkgs/by-name/sp/spl/package.nix
@@ -6,17 +6,17 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "spl";
-  version = "0.4.1";
+  version = "0.4.2";
 
   passthru.updateScript = nix-update-script { };
 
   src = fetchgit {
     url = "https://git.tudbut.de/tudbut/spl";
     rev = "v${version}";
-    hash = "sha256-ZYx8KeJ6B7Dgf1RrTQbW6fI/DjuuZksiyEePMNmGigA=";
+    hash = "sha256-cU6qSh4HM3os/A1w0+5TSZLkS2Y/C864qvmixkxPAh8=";
   };
 
-  cargoHash = "sha256-2vDX7ltYT+bsVLNDslYzs6FZ6Mplsz9RRQpMg+nigtU=";
+  cargoHash = "sha256-AWkyh3MRtnK+IzXu+h6jurNVMLDQVlBs2RsS2jn9lrA=";
 
   meta = {
     description = "Simple, concise, concatenative scripting language";
