From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/41] azure-cli-extensions.neuroshield: init at 1.0.0b1
Date: Fri, 11 Dec 2026 20:45:51 +0000
Message-ID: <601023.patch.8cb1a679f64f@nixpkgs.nixlore.dev>
In-Reply-To: <601023@nixpkgs.nixlore.dev>
References: <601023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601023/commits/8cb1a679f64fc642483775276b5b0d1ea8a94c15
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/az/azure-cli/extensions-generated.json | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.json b/pkgs/by-name/az/azure-cli/extensions-generated.json
index aeab989a71d7..00d97a50c77e 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.json
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.json
@@ -888,6 +888,13 @@
     "hash": "sha256-+/An+D0INb8udjy8p2PbRTsW1nsDTQATEIwwnDbZq5I=",
     "description": "Support for Azure Operator Nexus network cloud commands based on 2026-08-01-preview API version"
   },
+  "neuroshield": {
+    "pname": "neuroshield",
+    "version": "1.0.0b1",
+    "url": "https://azcliprod.blob.core.windows.net/cli-extensions/neuroshield-1.0.0b1-py3-none-any.whl",
+    "hash": "sha256-3EGAuYx5XmQogCo2dmVcVVl2dHdZfkOpHGdvPUqWzSw=",
+    "description": "Microsoft Azure Command-Line Tools Neuroshield Extension"
+  },
   "new-relic": {
     "pname": "new-relic",
     "version": "1.2.0",
