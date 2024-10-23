From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: Add pandapipbot
Date: Wed, 23 Oct 2024 05:43:33 +0000
Message-ID: <350640.patch.ad6d61fbe2e7@nixpkgs.nixlore.dev>
In-Reply-To: <350640@nixpkgs.nixlore.dev>
References: <350640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350640/commits/ad6d61fbe2e7b94db7b87632d1b329634fe42881
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 93ecaaf3098f..3e011d714315 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16329,6 +16329,12 @@
     githubId = 45835846;
     name = "Gavin John";
   };
+  pandapipbot = {
+    email = "gavinnjohn@gmail.com";
+    github = "Pandapipbot";
+    githubId = 183133546;
+    name = "Gavin John's Helper Robot";
+  };
   panicgh = {
     email = "nbenes.gh@xandea.de";
     github = "panicgh";
