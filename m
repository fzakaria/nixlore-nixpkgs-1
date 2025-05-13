From: "Relief Melone" <relief.melone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] using legacy-peer-deps
Date: Tue, 13 May 2025 08:21:24 +0000
Message-ID: <406702.patch.5899504f43f8@nixpkgs.nixlore.dev>
In-Reply-To: <406702@nixpkgs.nixlore.dev>
References: <406702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406702/commits/5899504f43f8d61d6ee063c013ceaa44885933de
X-GitHub-Login: relief-melone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/vscode-js-debug/default.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/default.nix
index 2eabf80f40cc..0514fb785770 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/default.nix
@@ -23,7 +23,7 @@ let
     version = "v1.100.0";
 
     npmDepsHash = "sha256-4SweyCohiTAMhGFwqmtQtmyic3/34azMTou6vpM2Bqo=";
-    npmPackFlags = [ "--ignore-scripts" ];
+    npmPackFlags = [ "--ignore-scripts" "--legacy-peer-deps" ];
     NODE_OPTIONS = "--openssl-legacy-provider";
   });
 
