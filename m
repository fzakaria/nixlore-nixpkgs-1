From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] kdePackages: update dependency info
Date: Thu, 17 Apr 2025 11:38:34 +0000
Message-ID: <399446.patch.4a8143c4b489@nixpkgs.nixlore.dev>
In-Reply-To: <399446@nixpkgs.nixlore.dev>
References: <399446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399446/commits/4a8143c4b48965416038649b8e1189d306a08aa4
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/dependencies.json | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/kde/generated/dependencies.json b/pkgs/kde/generated/dependencies.json
index 5fa3cd9a6b26..cadebb1f0d8c 100644
--- a/pkgs/kde/generated/dependencies.json
+++ b/pkgs/kde/generated/dependencies.json
@@ -1147,7 +1147,9 @@
       "kirigami",
       "kirigami-addons",
       "kquickimageeditor",
-      "prison"
+      "kwindowsystem",
+      "prison",
+      "qxmpp"
     ],
     "kajongg": [
       "extra-cmake-modules",
@@ -2769,7 +2771,6 @@
       "kitemmodels",
       "kmailtransport",
       "kmime",
-      "kstatusnotifieritem",
       "kwidgetsaddons",
       "kwindowsystem",
       "kxmlgui",
@@ -3929,6 +3930,7 @@
       "kcoreaddons",
       "ki18n",
       "kio",
+      "ktextwidgets",
       "qtkeychain",
       "sonnet",
       "syntax-highlighting"
@@ -6332,5 +6334,5 @@
       "kwindowsystem"
     ]
   },
-  "version": "7e4e118f"
+  "version": "f0a9ee94"
 }
\ No newline at end of file
