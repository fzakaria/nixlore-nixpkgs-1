From: "Relief Melone" <relief.melone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] added deps hash
Date: Tue, 13 May 2025 08:21:23 +0000
Message-ID: <406702.patch.2d2f540844d3@nixpkgs.nixlore.dev>
In-Reply-To: <406702@nixpkgs.nixlore.dev>
References: <406702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406702/commits/2d2f540844d330fa3be108da8b2262fcb152caa8
X-GitHub-Login: relief-melone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/vscode-js-debug/default.nix        | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/default.nix
index 82b3de0bdbe5..2eabf80f40cc 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/default.nix
@@ -22,6 +22,7 @@ let
     pname = "vscode-js-debug";
     version = "v1.100.0";
 
+    npmDepsHash = "sha256-4SweyCohiTAMhGFwqmtQtmyic3/34azMTou6vpM2Bqo=";
     npmPackFlags = [ "--ignore-scripts" ];
     NODE_OPTIONS = "--openssl-legacy-provider";
   });
