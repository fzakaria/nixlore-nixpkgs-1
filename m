From: "Joonas Rautiola" <joonas@rautiola.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add joinemm
Date: Sat, 26 Oct 2024 21:33:11 +0000
Message-ID: <351532.patch.a8aecfa2c340@nixpkgs.nixlore.dev>
In-Reply-To: <351532@nixpkgs.nixlore.dev>
References: <351532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351532/commits/a8aecfa2c340ef96da5d9b321aafd83c2baefafe
X-GitHub-Login: joinemm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fed81e98a0ff..7c0cf0ff2139 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10494,6 +10494,13 @@
     githubId = 168684553;
     name = "João Marques";
   };
+  joinemm = {
+    email = "joonas@rautiola.co";
+    github = "joinemm";
+    githubId = 26210439;
+    name = "Joonas Rautiola";
+    keys = [ { fingerprint = "87EC DD30 6614 E510 5299  F0D4 090E B48A 4669 AA54"; } ];
+  };
   jojosch = {
     name = "Johannes Schleifenbaum";
     email = "johannes@js-webcoding.de";
