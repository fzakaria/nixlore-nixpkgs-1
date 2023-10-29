From: "NewDawn0" <aci.v.i.iv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add self as maintainer
Date: Sun, 29 Oct 2023 14:17:21 +0000
Message-ID: <264174.patch.a0511833ca77@nixpkgs.nixlore.dev>
In-Reply-To: <264174@nixpkgs.nixlore.dev>
References: <264174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264174/commits/a0511833ca772d6f28b41b5e93469bf7b3c80bac
X-GitHub-Login: NewDawn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e235b30d7a3b..525cea2be017 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12624,6 +12624,14 @@
     githubId = 7845120;
     name = "Alex Martens";
   };
+  NewDawn0 = {
+    email = "aci.v.i.iv@gmail.com";
+    name = "NewDawn0 (Tom)";
+    github = "NewDawn0";
+    githubId = 92283105;
+    keys =
+      [{ fingerprint = "F7C5 CA01 C222 B098 F4D8  0B95 13DF F282 9750 1A33"; }];
+  };
   ngerstle = {
     name = "Nicholas Gerstle";
     email = "ngerstle@gmail.com";
