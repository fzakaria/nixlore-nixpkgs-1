From: "Ellie Frost" <web@stillinbeta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add stillinbeta
Date: Sat, 01 Mar 2025 06:36:59 +0000
Message-ID: <385993.patch.424b0882d031@nixpkgs.nixlore.dev>
In-Reply-To: <385993@nixpkgs.nixlore.dev>
References: <385993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385993/commits/424b0882d0318f70a5c8c0bb48a75256e07e1f9e
X-GitHub-Login: stillinbeta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 566b70056df9..951d5eb754c5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22490,6 +22490,12 @@
     keys = [ { fingerprint = "4E2D9B26940E0DABF376B7AF76762421D45837DE"; } ];
     matrix = "@qe7ftcyrpg:matrix.org";
   };
+  stillinbeta = {
+    email = "web@stillinbeta.com";
+    github = "stillinbeta";
+    githubId = 523632;
+    name = "Liz Frost";
+  };
   stites = {
     email = "sam@stites.io";
     github = "stites";
