From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/41] azure-cli-extensions.validate: init at 1.0.0b1
Date: Fri, 11 Dec 2026 20:45:45 +0000
Message-ID: <601023.patch.ad9cd9b7c310@nixpkgs.nixlore.dev>
In-Reply-To: <601023@nixpkgs.nixlore.dev>
References: <601023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601023/commits/ad9cd9b7c3109eba8f0812fff1c99c00899408c5
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/az/azure-cli/extensions-generated.json | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.json b/pkgs/by-name/az/azure-cli/extensions-generated.json
index 770a10801b4e..75ab82d2ae22 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.json
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.json
@@ -1196,6 +1196,13 @@
     "hash": "sha256-w66GnBNxSTGAue1x2wvcOEK61UyIMr62AHEY0mvtceg=",
     "description": "Microsoft Azure Command-Line Tools Trustedsigning Extension"
   },
+  "validate": {
+    "pname": "validate",
+    "version": "1.0.0b1",
+    "url": "https://azcliprod.blob.core.windows.net/cli-extensions/validate-1.0.0b1-py3-none-any.whl",
+    "hash": "sha256-M7gCpHbAx2shZZMNujLAtbsPouBKydwbaBm/ESHAlmw=",
+    "description": "Support for checking the syntax and parameters of commands and scripts without running them"
+  },
   "virtual-network-manager": {
     "pname": "virtual-network-manager",
     "version": "3.0.2",
