From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/37] azure-cli-extensions.computeschedule: init at 1.0.0b1
Date: Wed, 07 May 2025 06:46:01 +0000
Message-ID: <404857.patch.7b074ef02613@nixpkgs.nixlore.dev>
In-Reply-To: <404857@nixpkgs.nixlore.dev>
References: <404857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404857/commits/7b074ef0261384f50e7dd4a78c57535a4508f736
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-generated.json | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.json b/pkgs/by-name/az/azure-cli/extensions-generated.json
index b32b4ebf26ef..c7edc11b3639 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.json
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.json
@@ -202,6 +202,13 @@
     "hash": "sha256-nqYWLTf8M5C+Tc5kywXFxYgHAQTz6SpwGrR1RzVlqKk=",
     "description": "Translate ARM template to executable Azure CLI scripts"
   },
+  "computeschedule": {
+    "pname": "computeschedule",
+    "version": "1.0.0b1",
+    "url": "https://azcliprod.blob.core.windows.net/cli-extensions/computeschedule-1.0.0b1-py3-none-any.whl",
+    "hash": "sha256-0Y9gWNep/StKi09aOHUCCY37k/mkLLSZnQSvlq30gVc=",
+    "description": "Microsoft Azure Command-Line Tools Computeschedule Extension"
+  },
   "confidentialledger": {
     "pname": "confidentialledger",
     "version": "1.0.0",
