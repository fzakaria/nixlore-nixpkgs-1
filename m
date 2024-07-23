From: "Magnus Bergmark" <me@mange.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add Mange.
Date: Tue, 23 Jul 2024 23:08:18 +0000
Message-ID: <329531.patch.ff60f2ca07e5@nixpkgs.nixlore.dev>
In-Reply-To: <329531@nixpkgs.nixlore.dev>
References: <329531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329531/commits/ff60f2ca07e5007933e1bf2921520d2d76d607c0
X-GitHub-Login: Mange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index af21a01d2d92..7047511ec81b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12349,6 +12349,13 @@
     githubId = 115060;
     name = "Marek Maksimczyk";
   };
+  Mange = {
+    name = "Magnus Bergmark";
+    email = "me@mange.dev";
+    github = "Mange";
+    githubId = 1599;
+    keys = [ { fingerprint = "2EA6 F4AA 110A 1BF2 2275  19A9 0443 C69F 6F02 2CDE"; } ];
+  };
   mangoiv = {
     email = "contact@mangoiv.com";
     github = "mangoiv";
