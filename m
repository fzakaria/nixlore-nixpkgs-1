From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/41] azure-cli-extensions.edge-action: 1.0.0b4 -> 1.1.0
Date: Fri, 11 Dec 2026 20:46:18 +0000
Message-ID: <601023.patch.410193c07d9e@nixpkgs.nixlore.dev>
In-Reply-To: <601023@nixpkgs.nixlore.dev>
References: <601023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601023/commits/410193c07d9e71c053be5c8a454d7b81ced47609
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/az/azure-cli/extensions-generated.json | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.json b/pkgs/by-name/az/azure-cli/extensions-generated.json
index 65754ff2ea60..c4b604ddbc00 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.json
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.json
@@ -484,10 +484,10 @@
   },
   "edge-action": {
     "pname": "edge-action",
-    "version": "1.0.0b4",
-    "url": "https://azcliprod.blob.core.windows.net/cli-extensions/edge_action-1.0.0b4-py3-none-any.whl",
-    "hash": "sha256-bFIW0MS8t0ggUMfSU/VQki2VcYYQpALAVoPLGWt5aro=",
-    "description": "Microsoft Azure Command-Line Tools Extension for Azure Front Door Edge Actions"
+    "version": "1.1.0",
+    "url": "https://azcliprod.blob.core.windows.net/cli-extensions/edge_action-1.1.0-py3-none-any.whl",
+    "hash": "sha256-7UC18GKRnRFLYX6L8Wijj5Doq1vpzwUH8sCELrGEXbo=",
+    "description": "Manage Azure Front Door edge actions, deploy code versions, and configure execution filters"
   },
   "edgeoperator": {
     "pname": "edgeoperator",
