From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ascii: 3.20 -> 3.30
Date: Thu, 06 Jun 2024 17:18:36 +0000
Message-ID: <317794.patch.92a880288dcf@nixpkgs.nixlore.dev>
In-Reply-To: <317794@nixpkgs.nixlore.dev>
References: <317794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317794/commits/92a880288dcf3a7f295d1bbdd40958f3b8a648ad
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/ascii/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/ascii/default.nix b/pkgs/tools/text/ascii/default.nix
index b48fe90c1bf8..6a280bc516f9 100644
--- a/pkgs/tools/text/ascii/default.nix
+++ b/pkgs/tools/text/ascii/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ascii";
-  version = "3.20";
+  version = "3.30";
 
   src = fetchFromGitLab {
     owner = "esr";
     repo = "ascii";
     rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-vkU5QZdUfr8aGKlAK+4d4rL+lKD/7C7E1Ul1LPgfZXo=";
+    hash = "sha256-TE9YR5Va9tXaf2ZyNxz7d8lZRTgnD4Lz7FyqRDl1HNY=";
   };
 
   nativeBuildInputs = [
