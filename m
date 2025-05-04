From: "Emilia" <emilia@emilia.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add emilia
Date: Sun, 04 May 2025 03:17:18 +0000
Message-ID: <404038.patch.3f1cf450d187@nixpkgs.nixlore.dev>
In-Reply-To: <404038@nixpkgs.nixlore.dev>
References: <404038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404038/commits/3f1cf450d187be8714e4237174232a677d6b5bb0
X-GitHub-Login: Emiliaaah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 18664befdbbe..3eb696f51629 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7231,6 +7231,13 @@
     githubId = 428026;
     name = "embr";
   };
+  emilia = {
+    email = "nix@emilia.codes";
+    github = "emiliaaah";
+    githubId = 55017867;
+    name = "Emilia";
+    keys = [ { fingerprint = "F772 3569 4B43 B599 73C2  A931 1EFB E941 B89B B810"; } ];
+  };
   emilioziniades = {
     email = "emilioziniades@protonmail.com";
     github = "emilioziniades";
