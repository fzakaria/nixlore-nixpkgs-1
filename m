From: "Ivan Kirilov Dimitrov" <ivan@idimitrov.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] add myself as maintainer
Date: Sat, 18 May 2024 17:50:57 +0000
Message-ID: <312706.patch.b0eb22ca2023@nixpkgs.nixlore.dev>
In-Reply-To: <312706@nixpkgs.nixlore.dev>
References: <312706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312706/commits/b0eb22ca20233c0ac117626525ac56a589f42f88
X-GitHub-Login: ivandimitrov8080
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index df3308c01abf..ce9b0d418d08 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8908,6 +8908,15 @@
       fingerprint = "7311 2700 AB4F 4CDF C68C  F6A5 79C3 C47D C652 EA54";
     }];
   };
+  ivandimitrov8080 = {
+    email = "ivan@idimitrov.dev";
+    github = "ivandimitrov8080";
+    githubId = 80976541;
+    name = "Ivan Kirilov Dimitrov";
+    keys = [{
+      fingerprint = "C565 2E79 2A7A 9110 DFA7  F77D 0BDA D4B2 11C4 9294";
+    }];
+  };
   ivankovnatsky = {
     github = "ivankovnatsky";
     githubId = 75213;
