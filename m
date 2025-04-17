From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] kdePackages: update project metadata
Date: Thu, 17 Apr 2025 11:38:35 +0000
Message-ID: <399446.patch.d394dd82eb98@nixpkgs.nixlore.dev>
In-Reply-To: <399446@nixpkgs.nixlore.dev>
References: <399446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399446/commits/d394dd82eb9885449fb89ff699a1cf2a3acc118b
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/projects.json | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/kde/generated/projects.json b/pkgs/kde/generated/projects.json
index c206e5b0705c..9192503d8952 100644
--- a/pkgs/kde/generated/projects.json
+++ b/pkgs/kde/generated/projects.json
@@ -899,6 +899,12 @@
     "project_path": "documentation/hig-kde-org",
     "repo_path": "documentation/hig-kde-org"
   },
+  "documentation-kstars-docs-kde-org": {
+    "description": "Documentation for KStars",
+    "name": "documentation-kstars-docs-kde-org",
+    "project_path": "documentation/kstars-docs-kde-org",
+    "repo_path": "documentation/kstars-docs-kde-org"
+  },
   "documentation-openraster-org": {
     "description": "Sphinx setup for the Openraster.org (ORA specification) website",
     "name": "documentation-openraster-org",
@@ -2429,6 +2435,12 @@
     "project_path": "playground/libs/kdsoap-ws-discovery-client",
     "repo_path": "libraries/kdsoap-ws-discovery-client"
   },
+  "kecolab": {
+    "description": "Measuring Energy Usage Remotely with Online Portal",
+    "name": "kecolab",
+    "project_path": "playground/sdk/kecolab",
+    "repo_path": "sdk/kecolab"
+  },
   "keditbookmarks": {
     "description": "Bookmarks editor",
     "name": "keditbookmarks",
@@ -5993,6 +6005,12 @@
     "project_path": "playground/devtools/quanta",
     "repo_path": "unmaintained/quanta"
   },
+  "qxmpp": {
+    "description": "C++ XMPP client and server library",
+    "name": "qxmpp",
+    "project_path": "playground/libs/qxmpp",
+    "repo_path": "libraries/qxmpp"
+  },
   "qyoto": {
     "description": ".NET/Mono bindings for the Qt libraries.",
     "name": "qyoto",
