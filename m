From: "LoC" <loc@locrealloc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add loc
Date: Fri, 19 Jan 2024 17:21:16 +0000
Message-ID: <282101.patch.02828fc2d899@nixpkgs.nixlore.dev>
In-Reply-To: <282101@nixpkgs.nixlore.dev>
References: <282101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282101/commits/02828fc2d89921be541eb9fbef22d5aa7f9dedac
X-GitHub-Login: LoCrealloc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4ab9e817ada6..ae4b3ebe4d70 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10715,6 +10715,15 @@
     githubId = 169170;
     name = "Mathias Schreck";
   };
+  loc = {
+    matrix = "@loc:locrealloc.de";
+    github = "LoCrealloc";
+    githubId = 64095253;
+    name = "LoC";
+    keys = [{
+      fingerprint = "DCCE F73B 209A 6024 CAE7  F926 5563 EB4A 8634 4F15";
+    }];
+  };
   locallycompact = {
     email = "dan.firth@homotopic.tech";
     github = "locallycompact";
