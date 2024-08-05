From: "Builditluc" <git@builditluc.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: update builditluc
Date: Mon, 05 Aug 2024 15:23:56 +0000
Message-ID: <332505.patch.0d86ceca89a9@nixpkgs.nixlore.dev>
In-Reply-To: <332505@nixpkgs.nixlore.dev>
References: <332505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332505/commits/0d86ceca89a9705e955ba027e2071b3cd4263841
X-GitHub-Login: Builditluc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates the email for builditluc and adds a GPG fingerprint
---
 maintainers/maintainer-list.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 997f8636f396..7e94359892ae 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2637,10 +2637,11 @@
     name = "Roman Gerasimenko";
   };
   builditluc = {
-    email = "builditluc@icloud.com";
+    email = "git@builditluc.eu";
     github = "Builditluc";
     githubId = 37375448;
-    name = "Buildit";
+    name = "Builditluc";
+    keys = [ { fingerprint = "FF16E475723B8C1E57A6B2569374074AE2D6F20E"; } ];
   };
   bwlang = {
     email = "brad@langhorst.com";
