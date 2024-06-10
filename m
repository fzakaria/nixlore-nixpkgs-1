From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add MattSturgeon
Date: Mon, 10 Jun 2024 06:00:45 +0000
Message-ID: <318704.patch.c1e9a52cd461@nixpkgs.nixlore.dev>
In-Reply-To: <318704@nixpkgs.nixlore.dev>
References: <318704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318704/commits/c1e9a52cd46145329c3bc16da4de7272a9303995
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f8076c718c21..cf3f3c27dab7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12926,6 +12926,16 @@
     githubId = 11810057;
     name = "Matt Snider";
   };
+  MattSturgeon = {
+    email = "matt@sturgeon.me.uk";
+    github = "MattSturgeon";
+    githubId = 5046562;
+    matrix = "@mattsturg:matrix.org";
+    name = "Matt Sturgeon";
+    keys = [{
+      fingerprint = "7082 22EA 1808 E39A 83AC  8B18 4F91 844C ED1A 8299";
+    }];
+  };
   matusf = {
     email = "matus.ferech@gmail.com";
     github = "matusf";
