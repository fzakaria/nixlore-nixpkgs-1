From: "Nigel Banks" <nigel.g.banks@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove myself as maintainer of vadimcn.vscode-lldb
Date: Thu, 02 Jan 2025 19:33:12 +0000
Message-ID: <370342.patch.9991ac4ddfcb@nixpkgs.nixlore.dev>
In-Reply-To: <370342@nixpkgs.nixlore.dev>
References: <370342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370342/commits/9991ac4ddfcbdb55ad267345420d8b01b13ccda7
X-GitHub-Login: nigelgbanks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/vadimcn.vscode-lldb/default.nix   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix
index 20b81c3c70cd..a4dec529aba6 100644
--- a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix
@@ -199,7 +199,7 @@ stdenv.mkDerivation {
     description = "Native debugger extension for VSCode based on LLDB";
     homepage = "https://github.com/vadimcn/vscode-lldb";
     license = [ lib.licenses.mit ];
-    maintainers = [ lib.maintainers.nigelgbanks ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 }
