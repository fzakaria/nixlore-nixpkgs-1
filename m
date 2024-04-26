From: "Stella" <keksbg@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Removed `keksbg` from maintainers
Date: Fri, 26 Apr 2024 18:35:56 +0000
Message-ID: <307027.patch.8657c0b7c4e3@nixpkgs.nixlore.dev>
In-Reply-To: <307027@nixpkgs.nixlore.dev>
References: <307027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307027/commits/8657c0b7c4e329b20537042f0b739c49d4666b7f
X-GitHub-Login: keksbg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7641288dceaf..2ab459c3edb1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10381,15 +10381,6 @@
     github = "keenanweaver";
     githubId = 37268985;
   };
-  keksbg = {
-    email = "keksbg@riseup.net";
-    name = "Stella";
-    github = "keksbg";
-    githubId = 10682187;
-    keys = [{
-      fingerprint = "AB42 1F18 5A19 A160 AD77  9885 3D6D CA5B 6F2C 2A7A";
-    }];
-  };
   keldu = {
     email = "mail@keldu.de";
     github = "keldu";
