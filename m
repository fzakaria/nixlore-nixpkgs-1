From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nim_lk: 20241025 -> 20250309
Date: Sun, 09 Mar 2025 12:04:17 +0000
Message-ID: <388420.patch.6bcbe7d52143@nixpkgs.nixlore.dev>
In-Reply-To: <388420@nixpkgs.nixlore.dev>
References: <388420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388420/commits/6bcbe7d52143faec96dd58ada0b1e7f2ae028051
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nim_lk/package.nix | 2 +-
 pkgs/by-name/ni/nim_lk/sbom.json   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nim_lk/package.nix b/pkgs/by-name/ni/nim_lk/package.nix
index 17c069ba12b5..d4d80e83143c 100644
--- a/pkgs/by-name/ni/nim_lk/package.nix
+++ b/pkgs/by-name/ni/nim_lk/package.nix
@@ -17,7 +17,7 @@ buildNimSbom (finalAttrs: {
     owner = "~ehmry";
     repo = "nim_lk";
     rev = finalAttrs.version;
-    hash = "sha256-1WD1UVi6N7tftE69LAhx86Qxc97oMHKARFsCVGqtEm4=";
+    hash = "sha256-BZNQs8zMtBMcqafvU+WyjtBZQJ8zhQIPSR51j7C9Z6g=";
   };
 
   buildInputs = [ openssl ];
diff --git a/pkgs/by-name/ni/nim_lk/sbom.json b/pkgs/by-name/ni/nim_lk/sbom.json
index 46000bf289a8..2d7dc359ea95 100644
--- a/pkgs/by-name/ni/nim_lk/sbom.json
+++ b/pkgs/by-name/ni/nim_lk/sbom.json
@@ -7,7 +7,7 @@
       "bom-ref": "pkg:nim/nim_lk",
       "name": "nim_lk",
       "description": "Tool for generating Nim lockfiles",
-      "version": "20241025",
+      "version": "20250309",
       "authors": [
         {
           "name": "Emery Hemingway"
