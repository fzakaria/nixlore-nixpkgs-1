From: "Florian Richer" <florian.richer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] Update lib/strings.nix
Date: Fri, 15 Mar 2024 19:26:50 +0000
Message-ID: <296237.patch.bed284206e03@nixpkgs.nixlore.dev>
In-Reply-To: <296237@nixpkgs.nixlore.dev>
References: <296237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296237/commits/bed284206e0365e8e8bcff15127475572af1ea00
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: lolbinarycat <dogedoge61+github@gmail.com>
---
 lib/strings.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index ad841a49833a..67bb669d04e0 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -207,7 +207,7 @@ rec {
   makeLibraryPath = makeSearchPathOutput "lib" "lib";
 
   /* Construct an include search path (such as C_INCLUDE_PATH) containing the
-     includes for a set of packages
+     header files for a set of packages or paths.
 
      Example:
        makeIncludePath [ "/usr" "/usr/local" ]
