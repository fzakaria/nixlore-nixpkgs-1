From: "Florian Richer" <florian.richer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] Update lib/strings.nix
Date: Fri, 15 Mar 2024 19:26:49 +0000
Message-ID: <296237.patch.78f87f40e623@nixpkgs.nixlore.dev>
In-Reply-To: <296237@nixpkgs.nixlore.dev>
References: <296237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296237/commits/78f87f40e6236ca60d6b620ec4f607272c7e0ef2
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: lolbinarycat <dogedoge61+github@gmail.com>
---
 lib/strings.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index a4a566d35bda..ad841a49833a 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -206,7 +206,7 @@ rec {
   */
   makeLibraryPath = makeSearchPathOutput "lib" "lib";
 
-  /* Construct a include search path (such as C_INCLUDE_PATH) containing the
+  /* Construct an include search path (such as C_INCLUDE_PATH) containing the
      includes for a set of packages
 
      Example:
