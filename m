From: "Samuel-Martineau" <samuel@smartineau.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add samuel-martineau
Date: Wed, 29 Nov 2023 16:37:48 +0000
Message-ID: <270974.patch.38ca32db539b@nixpkgs.nixlore.dev>
In-Reply-To: <270974@nixpkgs.nixlore.dev>
References: <270974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270974/commits/38ca32db539b018235e2f3aa8dd88e249eb9c0da
X-GitHub-Login: Samuel-Martineau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 205541b186b1..0fc035e9e427 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15988,6 +15988,15 @@
     githubId = 132835;
     name = "Samuel Dionne-Riel";
   };
+  samuel-martineau = {
+    name = "Samuel Martineau";
+    email = "samuel@smartineau.me";
+    github = "Samuel-Martineau";
+    githubId = 44237969;
+    keys = [{
+      fingerprint = "79A1 CC17 67C7 32B6 A8A2  BF4F 71E0 8761 642D ACD2";
+    }];
+  };
   samuelrivas = {
     email = "samuelrivas@gmail.com";
     github = "samuelrivas";
