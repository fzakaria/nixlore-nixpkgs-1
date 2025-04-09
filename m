From: "Chad Crawford" <chad@cacrawford.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add chadac
Date: Wed, 09 Apr 2025 17:20:25 +0000
Message-ID: <397421.patch.f819e6067edd@nixpkgs.nixlore.dev>
In-Reply-To: <397421@nixpkgs.nixlore.dev>
References: <397421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397421/commits/f819e6067edd9aba8044611df2620bbe6c37318a
X-GitHub-Login: chadac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b0bfbd6571ca..83737a8a5723 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4152,6 +4152,21 @@
     githubId = 40013212;
     name = "Han Jeongjun";
   };
+  chadac = {
+    email = "chad@cacrawford.org";
+    matrix = "@chadac:matrix.org";
+    github = "chadac";
+    githubId = 5606757;
+    name = "Chad Crawford";
+    keys = [
+      {
+        fingerprint = "8BEC 8219 4053 C4D4 D3C4  00BC 91C7 9F35 36BA AA53";
+      }
+      {
+        fingerprint = "A98C B10C F2C7 5DCE 3FF5  E19F 728D B65C 0159 25A8";
+      }
+    ];
+  };
   chaduffy = {
     email = "charles@dyfis.net";
     github = "charles-dyfis-net";
