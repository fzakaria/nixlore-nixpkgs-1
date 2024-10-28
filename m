From: "Pete Erickson" <pete@opaque.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add petee
Date: Mon, 28 Oct 2024 04:33:22 +0000
Message-ID: <351808.patch.7a00485ba0de@nixpkgs.nixlore.dev>
In-Reply-To: <351808@nixpkgs.nixlore.dev>
References: <351808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351808/commits/7a00485ba0de5eec07f0bd67b7fa8387f1e718c8
X-GitHub-Login: PeteE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 86b6ac1a048b..8bc2747b39fc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16671,6 +16671,12 @@
     githubId = 63069986;
     name = "Per Stark";
   };
+  petee = {
+    name = "Pete Erickson";
+    email = "pete.perickson@gmail.com";
+    github = "petee";
+    githubId = 89916;
+  };
   petercommand = {
     email = "petercommand@gmail.com";
     github = "petercommand";
