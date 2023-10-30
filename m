From: "Daniel R" <wamirez@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add user "wamirez" to maintainer-list.nix
Date: Mon, 30 Oct 2023 18:21:41 +0000
Message-ID: <264415.patch.f1f005dca2ad@nixpkgs.nixlore.dev>
In-Reply-To: <264415@nixpkgs.nixlore.dev>
References: <264415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264415/commits/f1f005dca2add65704555fb714ae9c614f945172
X-GitHub-Login: wamirez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a9dcb0b64e47..09e10780a2a6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18862,6 +18862,13 @@
       fingerprint = "47F7 009E 3AE3 1DA7 988E  12E1 8C9B 0A8F C0C0 D862";
     }];
   };
+  wamirez = {
+    email = "wamirez@protonmail.com";
+    matrix = "@wamirez:matrix.org";
+    github = "wamirez";
+    githubId = 24505474;
+    name = "Daniel Ramirez";
+  };
   wamserma = {
     name = "Markus S. Wamser";
     email = "github-dev@mail2013.wamser.eu";
