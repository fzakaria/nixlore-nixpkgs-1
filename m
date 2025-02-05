From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polylux2pdfpc: 0.3.1 -> 0.4.0
Date: Wed, 05 Feb 2025 12:10:18 +0000
Message-ID: <379583.patch.14070d1405ec@nixpkgs.nixlore.dev>
In-Reply-To: <379583@nixpkgs.nixlore.dev>
References: <379583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379583/commits/14070d1405ecffecb936daa596fa1294f70a160b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polylux2pdfpc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/polylux2pdfpc/package.nix b/pkgs/by-name/po/polylux2pdfpc/package.nix
index a080b2b123e6..2022c475fecf 100644
--- a/pkgs/by-name/po/polylux2pdfpc/package.nix
+++ b/pkgs/by-name/po/polylux2pdfpc/package.nix
@@ -10,18 +10,18 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "polylux2pdfpc";
-  version = "0.3.1";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "andreasKroepelin";
     repo = "polylux";
     rev = "v${version}";
     sparseCheckout = [ dirname ];
-    hash = "sha256-GefX7XsUfOMCp2THstSizRGpKAoq7yquVukWQjGuFgc=";
+    hash = "sha256-41FgRejonvVTmE89WGm0Cqumm8lb6kkfxtkWV74UKJA=";
   };
   sourceRoot = "${src.name}/${dirname}";
 
-  cargoHash = "sha256-vmCaQxPkzz1ZVmtX7L3VeQb3kWhVqyPoQ1NrTSiJN9Y=";
+  cargoHash = "sha256-M5NGHDbGk8bz0RRfzA1o/6vWpc2FkGF0jdlJG7LY9cI=";
 
   passthru.updateScript = nix-update-script { };
 
