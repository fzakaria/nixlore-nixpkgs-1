From: "Ben Lovell" <ben.j.lovell@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add socksy
Date: Thu, 27 Jun 2024 16:18:35 +0000
Message-ID: <322957.patch.5e2f67878238@nixpkgs.nixlore.dev>
In-Reply-To: <322957@nixpkgs.nixlore.dev>
References: <322957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322957/commits/5e2f678782380c83ffcbf422078195d9f7508d70
X-GitHub-Login: socksy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 38c0a30d311a..3cb9955c8ece 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24967,6 +24967,12 @@
     githubId = 55726;
     name = "Stanislav Ochotnický";
   };
+  socksy = {
+    email = "ben.j.lovell@gmail.com";
+    github = "socksy";
+    githubId = 511549;
+    name = "Ben Lovell";
+  };
   sodagunz = {
     name = "sodagunz";
     github = "sodagunz";
