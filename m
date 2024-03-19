From: "Genevieve" <me@genevievemendoza.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add genevieve-me
Date: Tue, 19 Mar 2024 23:36:15 +0000
Message-ID: <297294.patch.a4388f4bd3a4@nixpkgs.nixlore.dev>
In-Reply-To: <297294@nixpkgs.nixlore.dev>
References: <297294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297294/commits/a4388f4bd3a4ae54260cad92c8497cb51fe892aa
X-GitHub-Login: genevieve-me
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 98d84131085b..0bbb96dfce57 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6994,6 +6994,12 @@
       fingerprint = "58CE D4BE 6B10 149E DA80  A990 2F48 6356 A4CB 30F3";
     }];
   };
+  genevieve-me = {
+    name = "Genevieve Mendoza";
+    email = "me@genevievemendoza.com";
+    github = "genevieve-me";
+    githubId = 140119870;
+  };
   genofire = {
     name = "genofire";
     email = "geno+dev@fireorbit.de";
