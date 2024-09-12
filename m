From: "Luka Leer" <luka.leer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add mahtaran
Date: Thu, 12 Sep 2024 22:33:38 +0000
Message-ID: <341464.patch.45a8f9c2d000@nixpkgs.nixlore.dev>
In-Reply-To: <341464@nixpkgs.nixlore.dev>
References: <341464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341464/commits/45a8f9c2d000caddd5e479d7e5e8787f002521ed
X-GitHub-Login: mahtaran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Luka Leer <luka.leer@gmail.com>
---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fe482a00e8a8..8e532f7256b5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12596,6 +12596,15 @@
     githubId = 24735185;
     name = "Mahmoud Ayman";
   };
+  mahtaran = {
+    email = "luka.leer@gmail.com";
+    github = "mahtaran";
+    githubId = 22727323;
+    name = "Luka Leer";
+    keys = [{
+      fingerprint = "C7FF B72E 0527 423A D470  E132 AA82 C4EB CB16 82E0";
+    }];
+  };
   majesticmullet = {
     email = "hoccthomas@gmail.com.au";
     github = "MajesticMullet";
