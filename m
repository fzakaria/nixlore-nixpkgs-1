From: "Duncan Dean" <git@dunxen.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lianad: 6.0 -> 8.0
Date: Sun, 10 Nov 2024 17:43:41 +0000
Message-ID: <355024.patch.d78c170e46e7@nixpkgs.nixlore.dev>
In-Reply-To: <355024@nixpkgs.nixlore.dev>
References: <355024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355024/commits/d78c170e46e73f7efb4c24530351fd5b4c5c34f2
X-GitHub-Login: dunxen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
  https://github.com/wizardsardine/liana/releases/tag/v7.0
  https://github.com/wizardsardine/liana/releases/tag/v8.0

Changes: wizardsardine/liana@v6.0...v8.0
---
 pkgs/by-name/li/lianad/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/lianad/package.nix b/pkgs/by-name/li/lianad/package.nix
index 094044274699..af1d38924ffd 100644
--- a/pkgs/by-name/li/lianad/package.nix
+++ b/pkgs/by-name/li/lianad/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "lianad";
-  version = "6.0"; # keep in sync with liana
+  version = "8.0"; # keep in sync with liana
 
   src = fetchFromGitHub {
     owner = "wizardsardine";
     repo = "liana";
     rev = "v${version}";
-    hash = "sha256-LLDgo4GoRTVYt72IT0II7O5wiMDrvJhe0f2yjzxQgsE=";
+    hash = "sha256-2aIaRZNIRgFdA+NVnzOkEE3kYA15CoNBrsNGBhIz0nU=";
   };
 
-  cargoHash = "sha256-a4hLtDXnEeTa0e1LcMkEPKEqGBp5bzWseq5Pe5ZYF1M=";
+  cargoHash = "sha256-/EkDAZPNka+vRWsAo4i/65lufUu8N/m8cfBsOInjaxQ=";
 
   buildInputs = [ udev ];
 
