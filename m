From: "Danilo Bargen" <mail@dbrgn.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add dbrgn
Date: Mon, 22 Jan 2024 23:30:29 +0000
Message-ID: <283030.patch.a9b5c3ce9013@nixpkgs.nixlore.dev>
In-Reply-To: <283030@nixpkgs.nixlore.dev>
References: <283030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283030/commits/a9b5c3ce90132e00fde003955f6aa9b2e6911556
X-GitHub-Login: dbrgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index dbed94efca19..e2a5b3cf1a32 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4350,6 +4350,15 @@
     githubId = 3179832;
     name = "D. Bohdan";
   };
+  dbrgn = {
+    email = "nix@dbrgn.ch";
+    github = "dbrgn";
+    githubId = 105168;
+    name = "Danilo B.";
+    keys = [{
+      fingerprint = "20EE 002D 778A E197 EF7D  0D2C B993 FF98 A90C 9AB1";
+    }];
+  };
   dbrock = {
     email = "daniel@brockman.se";
     github = "dbrock";
