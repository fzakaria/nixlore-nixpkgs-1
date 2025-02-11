From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] azure-cli-extensions.networkcloud: 2.0.0 -> 3.0.0b1
Date: Tue, 11 Feb 2025 09:24:03 +0000
Message-ID: <381115.patch.ab755113086c@nixpkgs.nixlore.dev>
In-Reply-To: <381115@nixpkgs.nixlore.dev>
References: <381115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381115/commits/ab755113086cd5561b7d3c2a0a29fdcb3e808fec
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-generated.json | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.json b/pkgs/by-name/az/azure-cli/extensions-generated.json
index 7be9444f9699..61d7b1d6f1d0 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.json
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.json
@@ -729,10 +729,10 @@
   },
   "networkcloud": {
     "pname": "networkcloud",
-    "version": "2.0.0",
-    "url": "https://azcliprod.blob.core.windows.net/cli-extensions/networkcloud-2.0.0-py3-none-any.whl",
-    "hash": "sha256-8ntKTSkGJwdhHJCeClEd7A0cUgRed8sV/l7qP5jAQhQ=",
-    "description": "Support for Azure Operator Nexus network cloud commands based on 2024-07-01 API version"
+    "version": "3.0.0b1",
+    "url": "https://azcliprod.blob.core.windows.net/cli-extensions/networkcloud-3.0.0b1-py3-none-any.whl",
+    "hash": "sha256-YGCfBmwvotljUiwopPmRGLx+4T3NOdp8YySgF9ro+KY=",
+    "description": "Support for Azure Operator Nexus network cloud commands based on 2024-10-01-preview API version"
   },
   "new-relic": {
     "pname": "new-relic",
