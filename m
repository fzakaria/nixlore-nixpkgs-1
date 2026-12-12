From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntfy-sh: 2.38.3 -> 2.38.4
Date: Sat, 12 Dec 2026 12:08:10 +0000
Message-ID: <601299.patch.4eb170000823@nixpkgs.nixlore.dev>
In-Reply-To: <601299@nixpkgs.nixlore.dev>
References: <601299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601299/commits/4eb1700008236d41e57f2ae5801e1a31cfd3d968
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntfy-sh/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/nt/ntfy-sh/package.nix b/pkgs/by-name/nt/ntfy-sh/package.nix
index 388a57ad323a..942f55b35287 100644
--- a/pkgs/by-name/nt/ntfy-sh/package.nix
+++ b/pkgs/by-name/nt/ntfy-sh/package.nix
@@ -18,7 +18,7 @@ buildGoModule (
     ui = buildNpmPackage {
       inherit (finalAttrs) src version;
       pname = "ntfy-sh-ui";
-      npmDepsHash = "sha256-pdqi756KHUxSqRQNTQ2sU8dVfouZxtFPcmnDScUXLUs=";
+      npmDepsHash = "sha256-wb4RX6+c4Xj/Y7tW/OhWA90Rf4cjQHob5k96V/5nrPw=";
 
       prePatch = ''
         cd web/
@@ -38,16 +38,16 @@ buildGoModule (
   in
   {
     pname = "ntfy-sh";
-    version = "2.38.3";
+    version = "2.38.4";
 
     src = fetchFromGitHub {
       owner = "binwiederhier";
       repo = "ntfy";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-rMjRzfFP0EsMeSzpuLYUSR3ZEZhxT68FHuYvkNlUvrk=";
+      hash = "sha256-YV62FvYO8gn1/CAB2YvoBoNAMx8Xrjjj9M9Zyb/4Mxo=";
     };
 
-    vendorHash = "sha256-95LnVy64ZHTx7bDoWeyvDME2T7nHf51y6+CaokW8R/Q=";
+    vendorHash = "sha256-SkkT1/x/qrm4IIAv9jBk0lyzaplcQShCLkCDPKkjZwQ=";
 
     doCheck = false;
 
