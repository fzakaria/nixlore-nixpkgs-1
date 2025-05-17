From: "jb" <jeanb.rocher@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainer: add jbrocher
Date: Sat, 17 May 2025 13:23:22 +0000
Message-ID: <407954.patch.fd5d8c52549c@nixpkgs.nixlore.dev>
In-Reply-To: <407954@nixpkgs.nixlore.dev>
References: <407954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407954/commits/fd5d8c52549c014ab1c39a809be5536f893f31d0
X-GitHub-Login: jbrocher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2e62f43928ed..d092c2294ed7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11176,6 +11176,12 @@
     matrix = "@jboy:utwente.io";
     name = "John Boy";
   };
+  jbr = {
+    email = "jeanb.rocher@gmail.com";
+    githubId = 16919118;
+    github = "jbrocher";
+    name = "Jean-Baptiste Rocher";
+  };
   jc = {
     name = "Josh Cooper";
     email = "josh@cooper.is";
