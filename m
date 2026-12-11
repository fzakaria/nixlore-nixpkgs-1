From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/41] azure-cli-extensions.appnet: init at 1.0.0
Date: Fri, 11 Dec 2026 20:45:48 +0000
Message-ID: <601023.patch.15a6e6846b22@nixpkgs.nixlore.dev>
In-Reply-To: <601023@nixpkgs.nixlore.dev>
References: <601023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601023/commits/15a6e6846b228f472738db3fcadee832d7d3ae75
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/az/azure-cli/extensions-generated.json | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.json b/pkgs/by-name/az/azure-cli/extensions-generated.json
index bbd33c4bef07..fb4fdf1e51c9 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.json
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.json
@@ -104,6 +104,13 @@
     "hash": "sha256-ATO7B3Dzzk8nswan5Tvym7eloe3OD9ZO+yrfkpTWZns=",
     "description": "Microsoft Azure Command-Line Tools ApicExtension Extension"
   },
+  "appnet": {
+    "pname": "appnet",
+    "version": "1.0.0",
+    "url": "https://azcliprod.blob.core.windows.net/cli-extensions/appnet-1.0.0-py3-none-any.whl",
+    "hash": "sha256-5A1t9XqpCDyfCZiPGgYVvNzrCLyZyczJvrxJDcYDVCY=",
+    "description": "Manage Azure Kubernetes Application Networks and their cluster members"
+  },
   "appnet-preview": {
     "pname": "appnet-preview",
     "version": "1.0.0b4",
