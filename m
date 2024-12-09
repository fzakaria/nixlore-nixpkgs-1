From: "ob7" <dev@ob7.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add ob7
Date: Mon, 09 Dec 2024 12:39:45 +0000
Message-ID: <363556.patch.51e0bfb5516a@nixpkgs.nixlore.dev>
In-Reply-To: <363556@nixpkgs.nixlore.dev>
References: <363556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363556/commits/51e0bfb5516a6a6d54ce25452f1dcf52d7da99ac
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0fd6c5d4807f..2e17e35df491 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16331,6 +16331,13 @@
     github = "oaksoaj";
     githubId = 103952141;
   };
+  ob7 = {
+    name = "ob7";
+    email = "dev@ob7.us";
+    github = "ob7";
+    githubId = 6877929;
+    keys = [{ fingerprint = "5C1C 0251 FA85 8C62 0E96  7AC5 2766 5625 0571 34E4"; }];
+  };
   obadz = {
     email = "obadz-nixos@obadz.com";
     github = "obadz";
