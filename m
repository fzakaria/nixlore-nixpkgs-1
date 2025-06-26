From: "qskkk" <durand.romain.rd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix(git-fleet): add maintainer
Date: Thu, 26 Jun 2025 20:24:51 +0000
Message-ID: <420327.patch.41777e101b57@nixpkgs.nixlore.dev>
In-Reply-To: <420327@nixpkgs.nixlore.dev>
References: <420327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420327/commits/41777e101b57179802d95e0a49f0a21c04d6fd71
X-GitHub-Login: qskkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 55fda4abe90f..c7cac10f1129 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20564,6 +20564,12 @@
     githubId = 115877;
     name = "Kenny Shen";
   };
+  qskkk = {
+    email = "durand.romain.rd@gmail.com";
+    github = "qskkk";
+    githubId = 32615508;
+    name = "qskkk";
+  };
   quadradical = {
     email = "nixos@henryhiles.com";
     github = "Henry-Hiles";
