From: "Chris McDonough" <chrism@plope.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] maintainers: add mcdonc
Date: Wed, 12 Jun 2024 06:56:33 +0000
Message-ID: <319249.patch.d050712f41c8@nixpkgs.nixlore.dev>
In-Reply-To: <319249@nixpkgs.nixlore.dev>
References: <319249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319249/commits/d050712f41c8a2f0be7355c213f0653540fd0135
X-GitHub-Login: mcdonc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d474941b8a95..4fae25a36bf3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13159,6 +13159,12 @@
       fingerprint = "D709 03C8 0BE9 ACDC 14F0  3BFB 77BF E531 397E DE94";
     }];
   };
+  mcdonc = {
+    email = "chrism@plope.com";
+    github = "mcdonc";
+    githubId = 125174;
+    name = "Chris McDonough";
+  };
   mcmtroffaes = {
     email = "matthias.troffaes@gmail.com";
     github = "mcmtroffaes";
