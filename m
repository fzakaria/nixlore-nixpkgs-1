From: "Florian Richer" <florian.richer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] Fix typo in docs
Date: Fri, 15 Mar 2024 19:26:48 +0000
Message-ID: <296237.patch.b6670d4ae1d2@nixpkgs.nixlore.dev>
In-Reply-To: <296237@nixpkgs.nixlore.dev>
References: <296237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296237/commits/b6670d4ae1d2b9b8481338d36a9614d6ff7cccb3
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 03b0eda992e5..a4a566d35bda 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -207,7 +207,7 @@ rec {
   makeLibraryPath = makeSearchPathOutput "lib" "lib";
 
   /* Construct a include search path (such as C_INCLUDE_PATH) containing the
-     libraries for a set of packages
+     includes for a set of packages
 
      Example:
        makeIncludePath [ "/usr" "/usr/local" ]
