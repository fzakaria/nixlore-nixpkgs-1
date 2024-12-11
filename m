From: "Mateus Auler" <mateus@auler.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add mateusauler
Date: Wed, 11 Dec 2024 14:00:24 +0000
Message-ID: <364236.patch.ac2c2f4cf9e7@nixpkgs.nixlore.dev>
In-Reply-To: <364236@nixpkgs.nixlore.dev>
References: <364236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364236/commits/ac2c2f4cf9e7d051f9dac3729a4ccb7f2c672c22
X-GitHub-Login: mateusauler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0bfa80425ccd..80478f7b5985 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13786,6 +13786,17 @@
     githubId = 28183516;
     name = "Mateusz Słodkowicz";
   };
+  mateusauler = {
+    email = "mateus@auler.dev";
+    github = "mateusauler";
+    githubId = 24767687;
+    name = "Mateus Auler";
+    keys = [
+      {
+        fingerprint = "A09D C093 3C37 4BFC 2B5A  269F 80A5 D62F 6EB7 D9F0";
+      }
+    ];
+  };
   math-42 = {
     email = "matheus.4200@gmail.com";
     github = "Math-42";
