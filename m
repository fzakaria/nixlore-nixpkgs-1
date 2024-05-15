From: "CherryKitten" <sammy@cherrykitten.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add cherrykitten
Date: Wed, 15 May 2024 08:23:44 +0000
Message-ID: <311881.patch.799516426613@nixpkgs.nixlore.dev>
In-Reply-To: <311881@nixpkgs.nixlore.dev>
References: <311881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311881/commits/79951642661372c6022eb2a5a955cc1d7de2c655
X-GitHub-Login: CherryKitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 783e974fce8e..947cb6f7797a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3525,6 +3525,16 @@
     githubId = 28303440;
     name = "Max Hausch";
   };
+  cherrykitten = {
+    email = "contact@cherrykitten.dev";
+    github = "cherrykitten";
+    githubId = 20300586;
+    matrix = "@sammy:cherrykitten.dev";
+    name = "CherryKitten";
+    keys = [{
+      fingerprint = "264C FA1A 194C 585D F822  F673 C01A 7CBB A617 BD5F";
+    }];
+  };
   chessai = {
     email = "chessai1996@gmail.com";
     github = "chessai";
