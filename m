From: =?utf-8?b?SnVhbiBDLiBNw7xsbGVy?= <me@juancmuller.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add juancmuller
Date: Mon, 29 Jan 2024 23:29:52 +0000
Message-ID: <284867.patch.a7019986fe97@nixpkgs.nixlore.dev>
In-Reply-To: <284867@nixpkgs.nixlore.dev>
References: <284867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284867/commits/a7019986fe97594a95e44d832f904c810be55aac
X-GitHub-Login: jcmuller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1ebc30f27d44..dfc6eb5680e2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9526,6 +9526,16 @@
     githubId = 5802758;
     name = "Joshua Trees";
   };
+  juancmuller = {
+    email = "nix@juancmuller.com";
+    githubId = 208500;
+    github = "jcmuller";
+    matrix = "@jcmuller@beeper.com";
+    name = "Juan C. Müller";
+    keys = [{
+      fingerprint = "D78D 25D8 A1B8 2596 267F  35B8 F44E A51A 28F9 B4A7";
+    }];
+  };
   juaningan = {
     email = "juaningan@gmail.com";
     github = "oneingan";
