From: "emneo" <emneo@kreog.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add emneo
Date: Fri, 21 Jun 2024 14:07:09 +0000
Message-ID: <321523.patch.57609481a8e3@nixpkgs.nixlore.dev>
In-Reply-To: <321523@nixpkgs.nixlore.dev>
References: <321523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321523/commits/57609481a8e3c1518ad014a3240311d685324970
X-GitHub-Login: emneo-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 516ef1a8da7d..5e46108d2dfc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5867,6 +5867,13 @@
     githubId = 13485450;
     name = "Emmanuel Rosa";
   };
+  emneo = {
+    name = "emneo";
+    email = "emneo@kreog.com";
+    github = "emneo-dev";
+    githubId = 44233177;
+    keys = [ { fingerprint = "5FD0 400D 0E78 EAF9 8431  4880 8EBF C4B9 24C6 2D20"; } ];
+  };
   emptyflask = {
     email = "jon@emptyflask.dev";
     github = "emptyflask";
