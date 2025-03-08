From: "Brandt Keller" <brandt.keller@defenseunicorns.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] fix(zarf): maintainer syntax
Date: Sat, 08 Mar 2025 19:06:11 +0000
Message-ID: <388272.patch.48df9a40230e@nixpkgs.nixlore.dev>
In-Reply-To: <388272@nixpkgs.nixlore.dev>
References: <388272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388272/commits/48df9a40230e91ca0e4dbdcfa3007e64a66e9e4a
X-GitHub-Login: brandtkeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Brandt Keller <brandt.keller@defenseunicorns.com>
---
 maintainers/maintainer-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8b7d86e6fa74..d4743225dd40 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3429,7 +3429,7 @@
     email = "brandtkeller@gmail.com";
     github = "brandtkeller";
     githubId = "43887158";
-    name = "Brandt Keller"
+    name = "Brandt Keller";
   };
   braydenjw = {
     email = "nixpkgs@willenborg.ca";
