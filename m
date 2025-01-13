From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: update numinit's email and keys
Date: Mon, 13 Jan 2025 01:40:30 +0000
Message-ID: <373340.patch.c034dd9a1f39@nixpkgs.nixlore.dev>
In-Reply-To: <373340@nixpkgs.nixlore.dev>
References: <373340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373340/commits/c034dd9a1f392c8fe84b92b689f11176f904dd53
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FD28 F9C9 81C5 D78E 56E8 8311 5C3E B94D 198F 1491 is getting phased in;
it's on a smartcard:

https://keyserver.ubuntu.com/pks/lookup?op=vindex&search=0x5c3eb94d198f1491

190B DA97 F616 DE35 6899 ED17 F819 F1AF 2FC1 C1FF is getting retired;
it was generated in 2014 and has served well for 10 years. o7, commander!

https://keyserver.ubuntu.com/pks/lookup?op=vindex&search=0xf819f1af2fc1c1ff

This commit is signed with the 0x5c3eb94d198f1491 key.
---
 maintainers/maintainer-list.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 15af0cae1334..aeffc2400bb5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16693,10 +16693,16 @@
     githubId = 99221043;
   };
   numinit = {
-    email = "me@numin.it";
+    email = "me+nixpkgs@numin.it";
+    name = "Morgan Jones";
     github = "numinit";
     githubId = 369111;
-    name = "Morgan Jones";
+    keys = [
+      # >=2025
+      { fingerprint = "FD28 F9C9 81C5 D78E 56E8  8311 5C3E B94D 198F 1491"; }
+      # <=2024
+      { fingerprint = "190B DA97 F616 DE35 6899  ED17 F819 F1AF 2FC1 C1FF"; }
+    ];
   };
   numkem = {
     name = "Sebastien Bariteau";
