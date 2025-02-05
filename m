From: "Tomas Kallup" <t.kallup@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Rename c3-lsp binary to c3lsp
Date: Wed, 05 Feb 2025 10:42:39 +0000
Message-ID: <379571.patch.4685f34d9853@nixpkgs.nixlore.dev>
In-Reply-To: <379571@nixpkgs.nixlore.dev>
References: <379571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379571/commits/4685f34d98531f983853b1e5b3c6e905e188837e
X-GitHub-Login: tomaskallup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c3/c3-lsp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/c3/c3-lsp/package.nix b/pkgs/by-name/c3/c3-lsp/package.nix
index 9bd26fde545e..a7eafdb7acaf 100644
--- a/pkgs/by-name/c3/c3-lsp/package.nix
+++ b/pkgs/by-name/c3/c3-lsp/package.nix
@@ -20,7 +20,7 @@ buildGoModule rec {
   vendorHash = "sha256-eT+Qirl0R1+di3JvXxggGK/nK9+nqw+8QEur+ldJXSc=";
 
   postInstall = ''
-    mv $out/bin/lsp $out/bin/c3-lsp
+    mv $out/bin/lsp $out/bin/c3lsp
   '';
 
   meta = {
@@ -29,7 +29,7 @@ buildGoModule rec {
     changelog = "https://github.com/pherrymason/c3-lsp/blob/${src.rev}/changelog.md";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ arthsmn ];
-    mainProgram = "c3-lsp";
+    mainProgram = "c3lsp";
     platforms = lib.platforms.all;
   };
 }
