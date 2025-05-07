From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/37] azure-cli-extensions.weights-and-biases: init at 1.0.0b1
Date: Wed, 07 May 2025 06:46:00 +0000
Message-ID: <404857.patch.f8d973d88a69@nixpkgs.nixlore.dev>
In-Reply-To: <404857@nixpkgs.nixlore.dev>
References: <404857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404857/commits/f8d973d88a69675d761800fdd0f08bfbfc6b00e6
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-generated.json | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.json b/pkgs/by-name/az/azure-cli/extensions-generated.json
index 1739e2b3115e..b32b4ebf26ef 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.json
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.json
@@ -1084,6 +1084,13 @@
     "hash": "sha256-kIsN8HzvZSF2oPK/D9z1i10W+0kD7jwG9z8Ls5E6XA8=",
     "description": "Additional commands for Azure AppService"
   },
+  "weights-and-biases": {
+    "pname": "weights-and-biases",
+    "version": "1.0.0b1",
+    "url": "https://azcliprod.blob.core.windows.net/cli-extensions/weights_and_biases-1.0.0b1-py3-none-any.whl",
+    "hash": "sha256-p961+8YG/7LsyS8b+xfEPq2hZeiwlwqBvnyXnkxoz3o=",
+    "description": "Microsoft Azure Command-Line Tools WeightsAndBiases Extension"
+  },
   "workloads": {
     "pname": "workloads",
     "version": "1.1.0",
