From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eg25-manager: 0.5.0 -> 0.5.2
Date: Sat, 02 Nov 2024 22:59:24 +0000
Message-ID: <353239.patch.bbe2ab8f35a9@nixpkgs.nixlore.dev>
In-Reply-To: <353239@nixpkgs.nixlore.dev>
References: <353239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353239/commits/bbe2ab8f35a9ec33dc53658c37343a2bd6d9ed62
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/mobian1/eg25-manager/-/tags/0.5.2
https://gitlab.com/mobian1/eg25-manager/-/tags/0.5.1
---
 pkgs/by-name/eg/eg25-manager/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/eg/eg25-manager/package.nix b/pkgs/by-name/eg/eg25-manager/package.nix
index 35514cf558eb..f76b07173fc9 100644
--- a/pkgs/by-name/eg/eg25-manager/package.nix
+++ b/pkgs/by-name/eg/eg25-manager/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eg25-manager";
-  version = "0.5.0";
+  version = "0.5.2";
 
   src = fetchFromGitLab {
     owner = "mobian1";
     repo = "eg25-manager";
     rev = finalAttrs.version;
-    hash = "sha256-hOOYrEM+W7nHc6AQMYg6XQj4dgkLoBQe9S1F65TWPUI=";
+    hash = "sha256-Zna+JplmYrxPYsXToJ3vKOPzPMZYB3bEdfT8GIAHATs=";
   };
 
   postPatch = ''
