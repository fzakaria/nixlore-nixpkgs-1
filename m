From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] code-cursor: 0.44.11->0.45.4
Date: Sun, 26 Jan 2025 20:17:42 +0000
Message-ID: <377104.patch.8db546a86fe0@nixpkgs.nixlore.dev>
In-Reply-To: <377104@nixpkgs.nixlore.dev>
References: <377104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377104/commits/8db546a86fe09f1d96f392edd0501685abff0d1f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/code-cursor/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
index bf46c9444b72..3c8bdab9ca43 100644
--- a/pkgs/by-name/co/code-cursor/package.nix
+++ b/pkgs/by-name/co/code-cursor/package.nix
@@ -8,16 +8,16 @@
 }:
 let
   pname = "cursor";
-  version = "0.44.11";
+  version = "0.45.4";
 
   sources = {
     x86_64-linux = fetchurl {
-      url = "https://download.todesktop.com/230313mzl4w4u92/cursor-0.44.11-build-250103fqxdt5u9z-x86_64.AppImage";
-      hash = "sha256-eOZuofnpED9F6wic0S9m933Tb7Gq7cb/v0kRDltvFVg=";
+      url = "https://download.todesktop.com/230313mzl4w4u92/cursor-0.45.4-build-250126vgr3vztvj-x86_64.AppImage";
+      hash = "sha256-b1HQrhqusIOjYcvHqySKUH6EVdLwG4iP6UOp9eCUD1M=";
     };
     aarch64-linux = fetchurl {
-      url = "https://download.todesktop.com/230313mzl4w4u92/cursor-0.44.11-build-250103fqxdt5u9z-arm64.AppImage";
-      hash = "sha256-mxq7tQJfDccE0QsZDZbaFUKO0Xc141N00ntX3oEYRcc=";
+      url = "https://download.todesktop.com/230313mzl4w4u92/cursor-0.45.4-build-250126vgr3vztvj-arm64.AppImage";
+      hash = "sha256-0byKEm2BTXr4HEqj6suUDVF10YLxnBz5i1xOToFGkYM=";
     };
   };
 
