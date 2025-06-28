From: =?utf-8?q?Luukas_P=C3=B6rtfors?= <lajp@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add lajp
Date: Sat, 28 Jun 2025 12:36:28 +0000
Message-ID: <420749.patch.aa2b60bb4f0e@nixpkgs.nixlore.dev>
In-Reply-To: <420749@nixpkgs.nixlore.dev>
References: <420749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420749/commits/aa2b60bb4f0e085d8810ebb403693a57d19f40ee
X-GitHub-Login: lajp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 17c86233489e..a7e6caa88841 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13893,6 +13893,17 @@
     githubId = 55911173;
     name = "Gwendolyn Quasebarth";
   };
+  lajp = {
+    email = "lajp@iki.fi";
+    github = "lajp";
+    githubId = 31856315;
+    name = "Luukas Pörtfors";
+    keys = [
+      {
+        fingerprint = "24E8 E4CC 0295 F4ED B9E0  B4A6 C913 9B8D EA65 BD82";
+      }
+    ];
+  };
   lamarios = {
     matrix = "@lamarios:matrix.org";
     github = "lamarios";
