From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] azure-cli-extensions.playwright-cli-extension: init at 1.0.0b1
Date: Tue, 14 Jan 2025 07:24:51 +0000
Message-ID: <373655.patch.b049d0151f3f@nixpkgs.nixlore.dev>
In-Reply-To: <373655@nixpkgs.nixlore.dev>
References: <373655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373655/commits/b049d0151f3f50d7e1097ff345ec19cdd8d005cf
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-generated.json | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.json b/pkgs/by-name/az/azure-cli/extensions-generated.json
index bf4c4b52064d..5912cd95c37d 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.json
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.json
@@ -804,6 +804,13 @@
     "hash": "sha256-/k47qFwfZZZqBZKR5G6+t8lW8o2isVtUGwSSdltiOZI=",
     "description": "Microsoft Azure Command-Line Tools PeeringManagementClient Extension"
   },
+  "playwright-cli-extension": {
+    "pname": "playwright-cli-extension",
+    "version": "1.0.0b1",
+    "url": "https://azcliprod.blob.core.windows.net/cli-extensions/playwright_cli_extension-1.0.0b1-py3-none-any.whl",
+    "hash": "sha256-bxsHF5TdEdT97up3pngs5HrNKOUJgHQpTrpxgWu42i0=",
+    "description": "Microsoft Azure Command-Line Tools PlaywrightCliExtension Extension"
+  },
   "portal": {
     "pname": "portal",
     "version": "0.1.3",
