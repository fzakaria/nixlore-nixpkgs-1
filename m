From: "deng232" <deng232@purdue.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/29] fix type issue
Date: Sat, 14 Jun 2025 02:01:28 +0000
Message-ID: <416571.patch.199a1207c6a8@nixpkgs.nixlore.dev>
In-Reply-To: <416571@nixpkgs.nixlore.dev>
References: <416571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416571/commits/199a1207c6a8add18616c97f6ed84ef0830fedd4
X-GitHub-Login: deng232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 12eb6f95d847..df82912a6f77 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6141,7 +6141,7 @@
   deng232 = {
     email = "deng759352757@gmail.com";
     github = "deng232";
-    githubId = "78670850";
+    githubId = 78670850;
     name = "anson Deng";
   };
   Denommus = {
