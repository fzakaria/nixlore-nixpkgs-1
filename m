From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] guacamole-server: 1.6.0-unstable-2025-05-16 -> 1.6.0-unstable-2025-06-29
Date: Sun, 29 Jun 2025 17:09:57 +0000
Message-ID: <421060.patch.159dc242d51f@nixpkgs.nixlore.dev>
In-Reply-To: <421060@nixpkgs.nixlore.dev>
References: <421060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421060/commits/159dc242d51ffda5690236780db6f6fa1546a89f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guacamole-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gu/guacamole-server/package.nix b/pkgs/by-name/gu/guacamole-server/package.nix
index 884c28a9afde..196924749629 100644
--- a/pkgs/by-name/gu/guacamole-server/package.nix
+++ b/pkgs/by-name/gu/guacamole-server/package.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "guacamole-server";
-  version = "1.6.0-unstable-2025-05-16";
+  version = "1.6.0-unstable-2025-06-29";
 
   src = fetchFromGitHub {
     owner = "apache";
     repo = "guacamole-server";
-    rev = "acb69735359d4d4a08f65d6eb0bde2a0da08f751";
-    hash = "sha256-rqGSQD9EYlK1E6y/3EzynRmBWJOZBrC324zVvt7c2vM=";
+    rev = "f3f5b9d76649ccc24f551cb166c81078f4b5e236";
+    hash = "sha256-OjTwAQzKUuXfwZXLsL9XjrJc/0be38CmAGG+CoCeNwk=";
   };
 
   NIX_CFLAGS_COMPILE = [
