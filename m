From: "Ryan Trimble" <mrtrimble2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] feat: add new maintainers Kilian Valkhof and Ryan Trimble to the maintainer list
Date: Sun, 13 Jul 2025 22:09:49 +0000
Message-ID: <424933.patch.96f235091ee3@nixpkgs.nixlore.dev>
In-Reply-To: <424933@nixpkgs.nixlore.dev>
References: <424933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424933/commits/96f235091ee390372fff6e7b07f2a71af7006636
X-GitHub-Login: mrtrimble
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 67a635615292..3cf785cef1d9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13256,6 +13256,12 @@
     githubId = 464625;
     name = "Enric Morales";
   };
+  kilian = {
+    email = "kilian@kilianvalkhof.com";
+    github = "kilian";
+    githubId = 41970;
+    name = "Kilian Valkhof";
+  };
   kilianar = {
     email = "mail@kilianar.de";
     github = "kilianar";
@@ -17088,6 +17094,12 @@
     githubId = 48406064;
     keys = [ { fingerprint = "6FAD DB43 D5A5 FE52 6835  0943 5B33 79E9 81EF 48B1"; } ];
   };
+  mrtrimble = {
+    name = "Ryan Trimble";
+    email = "mrtrimble2@gmail.com";
+    github = "mrtrimble";
+    githubId = 5217768;
+  };
   mrVanDalo = {
     email = "contact@ingolf-wagner.de";
     github = "mrVanDalo";
