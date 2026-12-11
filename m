From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/41] azure-cli-extensions.aiinfraoptimization: init at 1.0.0b2
Date: Fri, 11 Dec 2026 20:45:49 +0000
Message-ID: <601023.patch.6544fe77c265@nixpkgs.nixlore.dev>
In-Reply-To: <601023@nixpkgs.nixlore.dev>
References: <601023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601023/commits/6544fe77c265e5542559bd0047c0574cb7f87410
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/az/azure-cli/extensions-generated.json | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.json b/pkgs/by-name/az/azure-cli/extensions-generated.json
index fb4fdf1e51c9..9b8293e12827 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.json
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.json
@@ -55,6 +55,13 @@
     "hash": "sha256-z5G04SBrhpBQHYR8vkbD7BP2We96TTZ63XTtXo+X1pw=",
     "description": "Add AI powered examples to help content"
   },
+  "aiinfraoptimization": {
+    "pname": "aiinfraoptimization",
+    "version": "1.0.0b2",
+    "url": "https://azcliprod.blob.core.windows.net/cli-extensions/aiinfraoptimization-1.0.0b2-py3-none-any.whl",
+    "hash": "sha256-RFYtYyqpGmpwKi1NSZuhJoZTt0D6bzio+PZ8LPpiJH8=",
+    "description": "Recommend Azure virtual machine sizes for AI inference workloads"
+  },
   "aimanager": {
     "pname": "aimanager",
     "version": "2.0.1b1",
