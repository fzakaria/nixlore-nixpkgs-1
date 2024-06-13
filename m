From: "Joakim Repomaa" <joakim.repomaa@mocoapp.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add repomaa
Date: Thu, 13 Jun 2024 15:15:31 +0000
Message-ID: <319591.patch.dcc54fb22786@nixpkgs.nixlore.dev>
In-Reply-To: <319591@nixpkgs.nixlore.dev>
References: <319591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319591/commits/dcc54fb2278621999dc0a3f1bb4f38a63acd054e
X-GitHub-Login: repomaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fb60d7fa4e1d..8c26675635e1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17475,6 +17475,15 @@
     githubId = 3302;
     name = "Renzo Carbonara";
   };
+  repomaa = {
+    name = "Joakim Repomaa";
+    email = "nixpkgs@pimeys.pm";
+    github = "repomaa";
+    githubId = 1074324;
+    keys = [{
+      fingerprint = "F0AF 1CE3 4733 B223 17A8  937D 0555 7F53 CD3C 6458";
+    }];
+  };
   rettetdemdativ = {
     email = "michael@koeppl.dev";
     github = "rettetdemdativ";
