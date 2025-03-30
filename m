From: "qvalentin" <valentin.theodor@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] nixos/spliit: add manual redirects
Date: Sun, 30 Mar 2025 14:08:28 +0000
Message-ID: <394621.patch.7f3ea191537c@nixpkgs.nixlore.dev>
In-Reply-To: <394621@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621/commits/7f3ea191537cc2d4496b6662d6ac698b75adcb78
X-GitHub-Login: qvalentin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 5c4a6e4bc28c..dc939e913ea0 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1098,6 +1098,18 @@
   "module-services-samba-configuring-file-share": [
     "index.html#module-services-samba-configuring-file-share"
   ],
+  "module-services-spliit": [
+    "index.html#module-services-spliit"
+  ],
+  "module-services-spliit-basic-usage": [
+    "index.html#module-services-spliit-basic-usage"
+  ],
+  "module-services-spliit-external-database": [
+    "index.html#module-services-spliit-external-database"
+  ],
+  "module-services-spliit-extra-config-and-secrets": [
+    "index.html#module-services-spliit-extra-config-and-secrets"
+  ],
   "module-services-litestream": [
     "index.html#module-services-litestream"
   ],
