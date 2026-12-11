From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/41] azure-cli-extensions.agentfabric: init at 1.0.0b2
Date: Fri, 11 Dec 2026 20:45:47 +0000
Message-ID: <601023.patch.63e862d3529d@nixpkgs.nixlore.dev>
In-Reply-To: <601023@nixpkgs.nixlore.dev>
References: <601023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601023/commits/63e862d3529ddb4f302aa70bcac28f97146c3397
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/az/azure-cli/extensions-generated.json | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.json b/pkgs/by-name/az/azure-cli/extensions-generated.json
index 2a0a794a48cb..bbd33c4bef07 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.json
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.json
@@ -41,6 +41,13 @@
     "hash": "sha256-dviicXq9CP0j6YiMH9HLggxOphg4S7WqFZcSzBspUCM=",
     "description": "Manage Azure Enhanced Monitoring Extensions for SAP"
   },
+  "agentfabric": {
+    "pname": "agentfabric",
+    "version": "1.0.0b2",
+    "url": "https://azcliprod.blob.core.windows.net/cli-extensions/agentfabric-1.0.0b2-py3-none-any.whl",
+    "hash": "sha256-rELubMsCqJdFXb4hYaBr4Mb0HThs8OSqKCq9EUAFc/E=",
+    "description": "Manage Azure Agent Fabric resources"
+  },
   "ai-examples": {
     "pname": "ai-examples",
     "version": "0.2.6",
