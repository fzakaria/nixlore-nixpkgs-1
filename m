From: "William Artero" <git@artero.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add wwmoraes
Date: Mon, 12 Aug 2024 23:52:45 +0000
Message-ID: <334258.patch.bbd6b5db4d47@nixpkgs.nixlore.dev>
In-Reply-To: <334258@nixpkgs.nixlore.dev>
References: <334258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334258/commits/bbd6b5db4d47bc415c330bcaead0a7ff0f51b313
X-GitHub-Login: wwmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 441b9b322435..c0b053fdb677 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22326,6 +22326,14 @@
     github = "wuyoli";
     githubId = 104238274;
   };
+  wwmoraes = {
+    email = "nixpkgs@artero.dev";
+    github = "wwmoraes";
+    githubId = 682095;
+    keys = [ { fingerprint = "32B4 330B 1B66 828E 4A96  9EEB EED9 9464 5D7C 9BDE"; } ];
+    matrix = "@wwmoraes:hachyderm.io";
+    name = "William Artero";
+  };
   wykurz = {
     email = "wykurz@gmail.com";
     github = "wykurz";
