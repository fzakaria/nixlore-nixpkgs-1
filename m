From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] walk: 1.10.1 -> 1.13.0
Date: Fri, 21 Feb 2025 23:35:36 +0000
Message-ID: <384076.patch.0182f26e928b@nixpkgs.nixlore.dev>
In-Reply-To: <384076@nixpkgs.nixlore.dev>
References: <384076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384076/commits/0182f26e928bc76a7817cfead9f7b0cc3c3fa870
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/walk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/walk/package.nix b/pkgs/by-name/wa/walk/package.nix
index 441985c77f14..60a429de0fe1 100644
--- a/pkgs/by-name/wa/walk/package.nix
+++ b/pkgs/by-name/wa/walk/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "walk";
-  version = "1.10.1";
+  version = "1.13.0";
 
   src = fetchFromGitHub {
     owner = "antonmedv";
     repo = "walk";
     rev = "v${version}";
-    hash = "sha256-BglvfbJ0YTqErXt0UPJsX39gAFT5RF3oZV0yrJvcfaY=";
+    hash = "sha256-yvycd+Ob/C2MRR7k7Ip9xySnsXUg/znMr6+ocIN4WKU=";
   };
 
-  vendorHash = "sha256-MTM7zR5OYHbzAm07FTLvXVnESARg50/BZrB2bl+LtXM=";
+  vendorHash = "sha256-a66vA6eFzckxBpVtHaX0PBtulTBPbh7c6HY3dIZAym8=";
 
   meta = with lib; {
     description = "Terminal file manager";
