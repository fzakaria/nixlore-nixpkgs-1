From: "Malte Janz" <service.malte.j@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ludtwig: 0.8.3 -> 0.9.0
Date: Fri, 08 Nov 2024 13:50:55 +0000
Message-ID: <354493.patch.a431e9d6b93f@nixpkgs.nixlore.dev>
In-Reply-To: <354493@nixpkgs.nixlore.dev>
References: <354493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354493/commits/a431e9d6b93f96139ddc3b2c617da33911237404
X-GitHub-Login: MalteJanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/ludtwig/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lu/ludtwig/package.nix b/pkgs/by-name/lu/ludtwig/package.nix
index 18145c63a676..f4ab5b57ee6e 100644
--- a/pkgs/by-name/lu/ludtwig/package.nix
+++ b/pkgs/by-name/lu/ludtwig/package.nix
@@ -2,18 +2,18 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "ludtwig";
-  version = "0.8.3";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "MalteJanz";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-nkyi6X9W92yLaSPCg3zk0z/Pwue6dGK09iCDmWliFeg=";
+    hash = "sha256-J5UTVXUExVApA8VVTyhkO2JhpVCK45li9VBN+oM9TBI=";
   };
 
   checkType = "debug";
 
-  cargoHash = "sha256-CZOdxrQ/50xznc8cfvi+6QFmMpPOS1st+yVPtAkZ3/A=";
+  cargoHash = "sha256-czofgV5a9aQoLn4JaBUbytY/aHfgJv3Q8RU2j+fbXo8=";
 
   meta = with lib; {
     description = "Linter / Formatter for Twig template files which respects HTML and your time";
