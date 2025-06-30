From: "d7tun6" <d7tun6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] maintainers: add D7TUN6
Date: Mon, 30 Jun 2025 09:16:12 +0000
Message-ID: <421192.patch.95d13d1fb8be@nixpkgs.nixlore.dev>
In-Reply-To: <421192@nixpkgs.nixlore.dev>
References: <421192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421192/commits/95d13d1fb8bec8eebf7f3ae518d2900b571872c9
X-GitHub-Login: D7TUN6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   | 6 ++++++
 pkgs/games/papermc/derivation.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3913b641ace1..1eb8e06cd7af 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5482,6 +5482,12 @@
     github = "d4rkstar";
     githubId = 4957015;
   };
+  D7TUN6 = {
+    email = "d7tun6@gmail.com";
+    github = "D7TUN6";
+    githubId = 207599818;
+    name = "D7TUN6";
+  };
   da-luce = {
     email = "daltonluce42@gmail.com";
     github = "da-luce";
diff --git a/pkgs/games/papermc/derivation.nix b/pkgs/games/papermc/derivation.nix
index 125052abc754..8dfcb72e15eb 100644
--- a/pkgs/games/papermc/derivation.nix
+++ b/pkgs/games/papermc/derivation.nix
@@ -58,6 +58,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       aaronjanse
       neonfuz
       MayNiklas
+      D7TUN6
     ];
     mainProgram = "minecraft-server";
   };
