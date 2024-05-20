From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stylance-cli: 0.3.0 -> 0.4.0
Date: Mon, 20 May 2024 02:48:46 +0000
Message-ID: <313038.patch.f3b2fde369a4@nixpkgs.nixlore.dev>
In-Reply-To: <313038@nixpkgs.nixlore.dev>
References: <313038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313038/commits/f3b2fde369a47029c7968e36f27d947e4257b3ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stylance-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stylance-cli/package.nix b/pkgs/by-name/st/stylance-cli/package.nix
index 767d7370b766..1b9de33c3734 100644
--- a/pkgs/by-name/st/stylance-cli/package.nix
+++ b/pkgs/by-name/st/stylance-cli/package.nix
@@ -4,14 +4,14 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "stylance-cli";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchCrate {
     inherit pname version;
-    hash = "sha256-YQYYZxLypD5Nz8kllIaBFDoV8L2c9wzJwmszqPpjpmg=";
+    hash = "sha256-9RrBncFh6gv5QxXOi5IGY8pFsY6T5PB8L0yvWg5WoDU=";
   };
 
-  cargoHash = "sha256-ZzdLbsHRBgprdzmPVzywJx+wMMqRBsLeT84UIDMJbQM=";
+  cargoHash = "sha256-HB+uA/JR1cBWcSzyygzTp8NsCnkhkUMoR5F0HfPPwtQ=";
 
   meta = with lib; {
     description = "A library and cli tool for working with scoped CSS in rust";
