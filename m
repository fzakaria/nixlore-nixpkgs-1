From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add Zaczero
Date: Wed, 02 Jul 2025 06:39:28 +0000
Message-ID: <421692.patch.30fd733cfb1b@nixpkgs.nixlore.dev>
In-Reply-To: <421692@nixpkgs.nixlore.dev>
References: <421692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421692/commits/30fd733cfb1b854bb30ca1d1b0ecb231ed3c6fbe
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ea12046d9d72..1979fd723a75 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27929,6 +27929,17 @@
     githubId = 908716;
     name = "Zach Coyle";
   };
+  Zaczero = {
+    name = "Kamil Monicz";
+    email = "kamil@monicz.dev";
+    github = "Zaczero";
+    githubId = 10835147;
+    keys = [
+      {
+        fingerprint = "4E67 A4AC 2FA4 2A28 DB40  1FC8 F9FB 19F1 C1DC 9C23";
+      }
+    ];
+  };
   Zaechus = {
     email = "zaechus@proton.me";
     github = "Zaechus";
