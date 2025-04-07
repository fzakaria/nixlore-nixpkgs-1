From: "b0lle" <b0lle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] [Backport release-24.11] triforce-lv2: 0.2.0 -> 0.2.1 (#394958)
Date: Mon, 07 Apr 2025 23:38:37 +0000
Message-ID: <396943.patch.826bd56f674e@nixpkgs.nixlore.dev>
In-Reply-To: <396943@nixpkgs.nixlore.dev>
References: <396943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396943/commits/826bd56f674ef8c61bd738bc447a270f6f28e59f
X-GitHub-Login: b0lle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

triforce-lv2: 0.2.0 -> 0.2.1

(cherry picked from commit 7b7629e5a67d886b8c3c382542e20ee69a3bc7ec)

Co-authored-by: R. Ryantm <ryantm-bot@ryantm.com>
---
 pkgs/by-name/tr/triforce-lv2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/triforce-lv2/package.nix b/pkgs/by-name/tr/triforce-lv2/package.nix
index f6f156347537..a41fa390eea6 100644
--- a/pkgs/by-name/tr/triforce-lv2/package.nix
+++ b/pkgs/by-name/tr/triforce-lv2/package.nix
@@ -6,17 +6,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "triforce-lv2";
-  version = "0.2.0";
+  version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "chadmed";
     repo = "triforce";
     rev = version;
-    hash = "sha256-Rv4FHDmmTELYwrxfWDt/TghspLQBGgiREaq3KV98EQY=";
+    hash = "sha256-Y9ufUADhpT3NPj/OfhQ7xJoBqoOkPkVFA0TvUwCubrU=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-ltrvwvrzRPtgB4y/TeIHhIQdWAfo2NHTeDYvDqTuPXE=";
+  cargoHash = "sha256-qJ9DYlYr0CsnRAQ8DtiimWdf/kyTOLQOiqb2N747CE4=";
 
   installPhase = ''
     export LIBDIR=$out/lib
