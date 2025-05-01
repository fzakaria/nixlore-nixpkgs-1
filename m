From: "Culottes" <culottes@sagbot.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add culxttes
Date: Thu, 01 May 2025 01:45:11 +0000
Message-ID: <403196.patch.39ecf8774bb3@nixpkgs.nixlore.dev>
In-Reply-To: <403196@nixpkgs.nixlore.dev>
References: <403196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403196/commits/39ecf8774bb3297525107d43a73b811af88d276d
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4ec984d7d35a..45f0a3bac1c5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5197,6 +5197,17 @@
     githubId = 176372446;
     name = "Katja Kwast";
   };
+  culxttes = {
+    email = "culottes@sagbot.com";
+    name = "Edouard Haddag";
+    github = "culxttes";
+    githubId = 59392138;
+    keys = [
+      {
+        fingerprint = "C15C C360 2178 F45D BCD5  D07D A2A7 3EE1 93D1 6B42";
+      }
+    ];
+  };
   curran = {
     email = "curran@mercury.com";
     github = "curranosaurus";
