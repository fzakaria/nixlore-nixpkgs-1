From: "romner-set" <admin@cynosure.red>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add romner-set
Date: Sun, 13 Oct 2024 01:12:45 +0000
Message-ID: <348175.patch.0a3639583b7a@nixpkgs.nixlore.dev>
In-Reply-To: <348175@nixpkgs.nixlore.dev>
References: <348175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348175/commits/0a3639583b7a5a4b22dc19b2f643040eac155136
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5e5961ab42ce981752c100b1ecffa4cb6c925724)
---
 maintainers/maintainer-list.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e4addbb23e4c..1c59b372c2f4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17020,6 +17020,18 @@
     githubId = 1217934;
     name = "José Romildo Malaquias";
   };
+  romner-set = {
+    email = "admin@cynosure.red";
+    github = "romner-set";
+    githubId = 41077433;
+    name = "romner-set";
+    keys = [
+      {
+        # uploaded to https://keys.openpgp.org
+        fingerprint = "4B75 244B 0279 9598 FF3B  C21F 95FC 58F1 8CFD FAB0";
+      }
+    ];
+  };
   ronanmacf = {
     email = "macfhlar@tcd.ie";
     github = "RonanMacF";
