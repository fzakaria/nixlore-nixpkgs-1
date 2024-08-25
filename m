From: "gileri" <e+pgp9225@linuxw.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: Add gileri
Date: Sun, 25 Aug 2024 18:46:32 +0000
Message-ID: <337310.patch.fe4acbaaa8a1@nixpkgs.nixlore.dev>
In-Reply-To: <337310@nixpkgs.nixlore.dev>
References: <337310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337310/commits/fe4acbaaa8a1abb96c2ce87006f9e849574b4cf3
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a071bfdabb1e..a1f0e3e73117 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7553,6 +7553,17 @@
     githubId = 15957973;
     name = "Jeffry Molanus";
   };
+  gileri = {
+    email = "s@linuxw.info";
+    github = "gileri";
+    githubId = 493438;
+    name = "Éric Gillet";
+    keys = [
+      {
+        fingerprint = "E478 85DC 8F33 FA86 D3FC  183D 80A8 14DB 8ED5 70BC";
+      }
+    ];
+  };
   gilice = {
     email = "gilice@proton.me";
     github = "gilice";
