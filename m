From: "nanoyaki" <hanakretzer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] maintainers: add nanoyaki
Date: Thu, 26 Sep 2024 16:32:59 +0000
Message-ID: <344687.patch.4c621a3c10b1@nixpkgs.nixlore.dev>
In-Reply-To: <344687@nixpkgs.nixlore.dev>
References: <344687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344687/commits/4c621a3c10b1213ca2a4864a780cf2f2c2cd362b
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 74fec3f9b32a..a96f86a47c65 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16673,6 +16673,13 @@
     githubId = 17240342;
     name = "Nano Twerpus";
   };
+  nanoyaki = {
+    name = "Hana Kretzer";
+    email = "hanakretzer@gmail.com";
+    github = "nanoyaki";
+    githubId = 144328493;
+    keys = [ { fingerprint = "D89F 440C 6CD7 4753 090F  EC7A 4682 C5CB 4D9D EA3C"; } ];
+  };
   naphta = {
     github = "naphta";
     githubId = 6709831;
