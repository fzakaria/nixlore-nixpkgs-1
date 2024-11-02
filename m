From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/40] azure-cli-extensions.arcgateway: init at 1.0.0b1
Date: Sat, 02 Nov 2024 11:36:18 +0000
Message-ID: <353094.patch.2036403fdb8b@nixpkgs.nixlore.dev>
In-Reply-To: <353094@nixpkgs.nixlore.dev>
References: <353094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353094/commits/2036403fdb8b5928825653dc066669d7850c1a3c
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-generated.json | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.json b/pkgs/by-name/az/azure-cli/extensions-generated.json
index 67de741e20a6..c402b26816ea 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.json
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.json
@@ -104,6 +104,13 @@
     "hash": "sha256-f9ctJ+Sw7O2jsrTzAcegwwaP6ouW1w+fyq0UIkDefQ0=",
     "description": "Microsoft Azure Command-Line Tools App Service on Kubernetes Extension"
   },
+  "arcgateway": {
+    "pname": "arcgateway",
+    "version": "1.0.0b1",
+    "url": "https://azcliprod.blob.core.windows.net/cli-extensions/arcgateway-1.0.0b1-py3-none-any.whl",
+    "hash": "sha256-Mw/R8ZdL7OFtySTjU3MbHw9EA6WONuM0dwXwHb2/A9E=",
+    "description": "Microsoft Azure Command-Line Tools Arcgateway Extension"
+  },
   "astronomer": {
     "pname": "astronomer",
     "version": "1.0.0",
