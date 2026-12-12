From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.pflannery.vscode-versionlens: 1.28.0 -> 1.30.0
Date: Sat, 12 Dec 2026 16:40:22 +0000
Message-ID: <601424.patch.28b49d78f060@nixpkgs.nixlore.dev>
In-Reply-To: <601424@nixpkgs.nixlore.dev>
References: <601424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601424/commits/28b49d78f0600b8c611851f49f01846be1e76605
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/pflannery.vscode-versionlens/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/pflannery.vscode-versionlens/default.nix b/pkgs/applications/editors/vscode/extensions/pflannery.vscode-versionlens/default.nix
index e39cded3c0eb..f1457b28956f 100644
--- a/pkgs/applications/editors/vscode/extensions/pflannery.vscode-versionlens/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/pflannery.vscode-versionlens/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "vscode-versionlens";
     publisher = "pflannery";
-    version = "1.28.0";
-    hash = "sha256-IZjTHE51hdrQpDndsz5bBCKre0zmWkCAJa/v8k4iLy0=";
+    version = "1.30.0";
+    hash = "sha256-nk2Ri9D0C2HEfwSfbuur/YiDS7F7tzBV5moE96F+uao=";
   };
 
   meta = {
