From: "nick" <twohexed@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Create illixion.vscode-vibrancy-continued
Date: Mon, 17 Feb 2025 06:43:52 +0000
Message-ID: <382759.patch.00384411011d@nixpkgs.nixlore.dev>
In-Reply-To: <382759@nixpkgs.nixlore.dev>
References: <382759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382759/commits/00384411011d44930e27c170f1fafdcb54c4766f
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../illixion.vscode-vibrancy-continued        | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/illixion.vscode-vibrancy-continued

diff --git a/pkgs/applications/editors/vscode/extensions/illixion.vscode-vibrancy-continued b/pkgs/applications/editors/vscode/extensions/illixion.vscode-vibrancy-continued
new file mode 100644
index 000000000000..6972bbe45d87
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/illixion.vscode-vibrancy-continued
@@ -0,0 +1,19 @@
+{ lib, vscode-utils }:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "vscode-vibrancy-continued";
+    publisher = "illixion";
+    version = "1.1.44";
+    hash = "sha256-6YMr64MTtJrmMMMPW/s6hMh/IilDqLMrspKRPT4uSpM=";
+  };
+
+  meta = with lib; {
+    changelog = "https://marketplace.visualstudio.com/items/illixion.vscode-vibrancy-continued/changelog";
+    description = "Vibrancy Effect for Visual Studio Code";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=illixion.vscode-vibrancy-continued";
+    homepage = "https://github.com/illixion/vscode-vibrancy-continued#readme";
+    license = licenses.mit;
+    maintainers = with maintainers; [ 2hexed ];
+  };
+}
