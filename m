From: "Matt Field" <matt@mild.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/69] maintainers: add mattfield
Date: Fri, 25 Apr 2025 19:07:43 +0000
Message-ID: <401848.patch.73aff8e55cb2@nixpkgs.nixlore.dev>
In-Reply-To: <401848@nixpkgs.nixlore.dev>
References: <401848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401848/commits/73aff8e55cb2e1b34fdf9999eee0c20680d720b4
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 362e77baf983..27c70c7d010f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15028,6 +15028,17 @@
     githubId = 3139724;
     name = "Matteo Pacini";
   };
+  mattfield = {
+    email = "matt@mild.systems";
+    github = "mattfield";
+    githubId = 686826;
+    name = "Matt Field";
+    keys = [
+      {
+        fingerprint = "8BEE 1295 D9EC 9560 0273  7E57 45B8 21B5 CB29 C07A";
+      }
+    ];
+  };
   matthewbauer = {
     email = "mjbauer95@gmail.com";
     github = "matthewbauer";
