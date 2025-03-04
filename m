From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nu_scripts: 0-unstable-2025-02-17 -> 0-unstable-2025-02-28
Date: Tue, 04 Mar 2025 15:18:45 +0000
Message-ID: <387032.patch.9944ae16313c@nixpkgs.nixlore.dev>
In-Reply-To: <387032@nixpkgs.nixlore.dev>
References: <387032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387032/commits/9944ae16313c53d06da24b14d6b7ddcc32a687ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nu_scripts/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/nu_scripts/package.nix b/pkgs/by-name/nu/nu_scripts/package.nix
index 51e434752684..ad0a8d132839 100644
--- a/pkgs/by-name/nu/nu_scripts/package.nix
+++ b/pkgs/by-name/nu/nu_scripts/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "nu_scripts";
-  version = "0-unstable-2025-02-17";
+  version = "0-unstable-2025-02-28";
 
   src = fetchFromGitHub {
     owner = "nushell";
     repo = pname;
-    rev = "a8919f9c01ec4ece1cef8a08f3d6df32d616ea95";
-    hash = "sha256-nbucy8iy0ADNDEIuQ1cdN7Yl9oV9ZF64vgGXKqh0K64=";
+    rev = "698e24064710f9dcaca8d378181c8b954e37ac6e";
+    hash = "sha256-VcPydbV2zEhQGJajBI1DRuJYJ/XKbTWsCGecDLGeLAs=";
   };
 
   installPhase = ''
