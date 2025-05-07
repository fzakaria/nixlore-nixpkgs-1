From: "salledelavage" <salledelavager@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add grosheth
Date: Wed, 07 May 2025 12:18:48 +0000
Message-ID: <404903.patch.6783755da9a1@nixpkgs.nixlore.dev>
In-Reply-To: <404903@nixpkgs.nixlore.dev>
References: <404903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404903/commits/6783755da9a1fdbb86e40eda6438e25a5067dc77
X-GitHub-Login: grosheth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d5462acd543c..048075771151 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9102,6 +9102,12 @@
     githubId = 343415;
     name = "Greg Roodt";
   };
+  grosheth = {
+    email = "salledelavager@gmail.com";
+    github = "grosheth";
+    githubId = 90095152;
+    name = "Alex Hethrington";
+  };
   gruve-p = {
     email = "groestlcoin@gmail.com";
     github = "gruve-p";
