From: =?utf-8?q?Daniel_von_E=C3=9Fen?= <daniel@vonessen.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.exiasr.hadolint: init at 1.1.2
Date: Mon, 16 Oct 2023 08:38:39 +0000
Message-ID: <261353.patch.d553842b082c@nixpkgs.nixlore.dev>
In-Reply-To: <261353@nixpkgs.nixlore.dev>
References: <261353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261353/commits/d553842b082cae1f03004bbb11ef4d499406622d
X-GitHub-Login: bitfoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix         | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index c78623f009e1..28501980c17a 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1384,6 +1384,21 @@ let
         };
       };
 
+      exiasr.hadolint = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          publisher = "exiasr";
+          name = "hadolint";
+          version = "1.1.2";
+          sha256 = "sha256-6GO1f8SP4CE8yYl87/tm60FdGHqHsJA4c2B6UKVdpgM=";
+        };
+        meta = {
+          description = "The extension uses the hadolint binary installed in the system. If the binary is not existed in $PATH, the extension will not work as expected.";
+          homepage = "https://github.com/michaellzc/vscode-hadolint#readme";
+          changelog = "https://marketplace.visualstudio.com/items/exiasr.hadolint/changelog";
+          license = lib.licenses.mit;
+        };
+      };
+
       file-icons.file-icons = buildVscodeMarketplaceExtension {
         meta = {
           changelog = "https://marketplace.visualstudio.com/items/file-icons.file-icons/changelog";
