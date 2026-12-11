From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/41] azure-cli-extensions.koreai-artemis: init at 1.0.0b1
Date: Fri, 11 Dec 2026 20:45:46 +0000
Message-ID: <601023.patch.9dd6836c5247@nixpkgs.nixlore.dev>
In-Reply-To: <601023@nixpkgs.nixlore.dev>
References: <601023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601023/commits/9dd6836c5247d0623934f36e9630bca29cc1f814
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/az/azure-cli/extensions-generated.json | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.json b/pkgs/by-name/az/azure-cli/extensions-generated.json
index 75ab82d2ae22..2a0a794a48cb 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.json
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.json
@@ -713,6 +713,13 @@
     "hash": "sha256-2O5Pzvs7z/So+CqgiLe+BOJuvClJIhQABGM4Cxsfmu0=",
     "description": "Microsoft Azure Command-Line Tools Keyvault-preview Extension"
   },
+  "koreai-artemis": {
+    "pname": "koreai-artemis",
+    "version": "1.0.0b1",
+    "url": "https://azcliprod.blob.core.windows.net/cli-extensions/koreai_artemis-1.0.0b1-py3-none-any.whl",
+    "hash": "sha256-hKkou8XJfPdGmUd3+2erw9MarHnuudzLzUx8SB7D/+4=",
+    "description": "Microsoft Azure Command-Line Tools Kore.ai Artemis Extension"
+  },
   "kusto": {
     "pname": "kusto",
     "version": "0.5.0",
