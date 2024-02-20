From: "vladi" <vladi@aresgate.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add evilbulgarian Vladi Gergov
Date: Tue, 20 Feb 2024 05:25:10 +0000
Message-ID: <290116.patch.a7dfee8bdd30@nixpkgs.nixlore.dev>
In-Reply-To: <290116@nixpkgs.nixlore.dev>
References: <290116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290116/commits/a7dfee8bdd304abf60b3ccc98265457a4be07078
X-GitHub-Login: evilbulgarian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 961b17b49c12..527147af987a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5998,6 +5998,15 @@
     githubId = 159288204;
     name = "evey";
   };
+  evilbulgarian = {
+    email = "vladi@aresgate.net";
+    github = "evilbulgarian";
+    githubId = 1960413;
+    name = "Vladi Gergov";
+    keys = [{
+      fingerprint = "50D5 67C5 D693 15A2 76F5  5634 3758 5F3C A9EC BFA4";
+    }];
+  };
   evilmav = {
     email = "elenskiy.ilya@gmail.com";
     github = "evilmav";
