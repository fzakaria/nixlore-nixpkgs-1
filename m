From: "LoC" <loc@locrealloc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add loc
Date: Fri, 19 Jan 2024 12:45:51 +0000
Message-ID: <282049.patch.1d30622d323d@nixpkgs.nixlore.dev>
In-Reply-To: <282049@nixpkgs.nixlore.dev>
References: <282049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282049/commits/1d30622d323d7cf3554d337d29d814d6c4044af9
X-GitHub-Login: LoCrealloc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 81c7b6dbc8a3..b8030f4ac22e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10709,6 +10709,15 @@
     githubId = 169170;
     name = "Mathias Schreck";
   };
+  loc = {
+    matrix = "@loc:locrealloc.de";
+    github = "LoCrealloc";
+    githubId = 64095253;
+    name = "LoC";
+    key = [{
+      fingerprint = "DCCE F73B 209A 6024 CAE7  F926 5563 EB4A 8634 4F15";
+    }];
+  };
   locallycompact = {
     email = "dan.firth@homotopic.tech";
     github = "locallycompact";
