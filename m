From: "Brandt Keller" <brandt.keller@defenseunicorns.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] fix(zarf): githubId type not string
Date: Sat, 08 Mar 2025 19:06:13 +0000
Message-ID: <388272.patch.0da0c2fd1d3b@nixpkgs.nixlore.dev>
In-Reply-To: <388272@nixpkgs.nixlore.dev>
References: <388272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388272/commits/0da0c2fd1d3b17d78a0d1926df0edd4a99ca282f
X-GitHub-Login: brandtkeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Brandt Keller <brandt.keller@defenseunicorns.com>
---
 maintainers/maintainer-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d4743225dd40..fb0bbec040e7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3428,7 +3428,7 @@
   brandtkeller = {
     email = "brandtkeller@gmail.com";
     github = "brandtkeller";
-    githubId = "43887158";
+    githubId = 43887158;
     name = "Brandt Keller";
   };
   braydenjw = {
