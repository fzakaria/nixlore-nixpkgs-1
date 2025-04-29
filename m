From: =?utf-8?q?Quirin_Br=C3=A4ndli?= <qbraendli@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.sunshaoce.risc-v: init at 1.9.1
Date: Tue, 29 Apr 2025 09:46:22 +0000
Message-ID: <402784.patch.930b4ae8666f@nixpkgs.nixlore.dev>
In-Reply-To: <402784@nixpkgs.nixlore.dev>
References: <402784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402784/commits/930b4ae8666fc60f97a9f93010befdc410bd05c2
X-GitHub-Login: QF0xB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix        | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index c9af8689d866..993e94a6bad0 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -4725,6 +4725,22 @@ let
         };
       };
 
+      sunshaoce.risc-v = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          hash = "sha256-d6sf7is/vAiP11KdPlwbtqz3FZOvidlxj9yHHJAb5vU=";
+          name = "risc-v";
+          publisher = "sunshaoce";
+          version = "1.158.10";
+        };
+        meta = {
+          description = "Most Comprehensive RISC-V ASM Highlighting";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=sunshaoce.RISC-V";
+          homepage = "https://github.com/sunshaoce/RISC-V";
+          license = lib.licenses.mit;
+          maintainers = [ lib.maintainers.qf0xb ];
+        };
+      };
+
       svelte.svelte-vscode = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "svelte-vscode";
