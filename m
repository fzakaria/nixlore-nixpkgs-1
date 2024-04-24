From: "Sarah Dellysse" <me@sqlazer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add sqlazer
Date: Wed, 24 Apr 2024 14:34:55 +0000
Message-ID: <306554.patch.96cabae9bb54@nixpkgs.nixlore.dev>
In-Reply-To: <306554@nixpkgs.nixlore.dev>
References: <306554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306554/commits/96cabae9bb547b7c1d97f8efa0c9141254f61d04
X-GitHub-Login: sdellysse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7641288dceaf..b677afd9cb41 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19038,6 +19038,12 @@
     githubId = 8904314;
     name = "Konstantin Nick";
   };
+  sqlazer = {
+    email = "me@sqlazer.com";
+    github = "sdellysse";
+    githubId = 293035;
+    name = "sqlazer";
+  };
   squalus = {
     email = "squalus@squalus.net";
     github = "squalus";
