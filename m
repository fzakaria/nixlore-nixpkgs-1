From: "HaskellHegemonie" <znerol@mail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add HaskellHegemonie
Date: Fri, 16 Aug 2024 21:54:19 +0000
Message-ID: <335246.patch.a3d465e708e1@nixpkgs.nixlore.dev>
In-Reply-To: <335246@nixpkgs.nixlore.dev>
References: <335246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335246/commits/a3d465e708e1edb4d2f7050ca7e4c98cdeb2c1de
X-GitHub-Login: HaskellHegemonie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: HaskellHegemonie <znerol@mail.de>
---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a02b6f0be78f..9053257933bd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8024,6 +8024,13 @@
     githubId = 62279738;
     name = "Håkon Arvidsen";
   };
+  HaskellHegemonie = {
+    name = "HaskellHegemonie";
+    email = "haskellisierer@proton.me";
+    github = "HaskellHegemonie";
+    githubId = 73712423;
+    keys = [ { fingerprint = "A559 0A2A 5B06 1923 3917  5F13 5622 C205 6513 577B"; } ];
+  };
   haslersn = {
     email = "haslersn@fius.informatik.uni-stuttgart.de";
     github = "haslersn";
