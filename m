From: "DataHearth" <dev@antoine-langlois.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] update sha256
Date: Thu, 25 Jan 2024 00:51:15 +0000
Message-ID: <283635.patch.4bb83399b413@nixpkgs.nixlore.dev>
In-Reply-To: <283635@nixpkgs.nixlore.dev>
References: <283635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283635/commits/4bb83399b4136de835d27d7dfdba97c6908ed3ed
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 1cdcb13de27f..d80c0496875c 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1245,7 +1245,7 @@ let
           name = "vscode-html-css";
           publisher = "ecmel";
           version = "2.0.7";
-          sha256 = "44ac46f826625f0a4aec40f2542f32c161e672ff96f45a548d0bccd9feed04ef";
+          sha256 = "865719b24597de28171aa3c737fce9a6678eee96c63b553bd0ecdd60d0fc6cf6";
         };
         meta = {
           changelog = "https://marketplace.visualstudio.com/items/ecmel.vscode-html-css/changelog";
