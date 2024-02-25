From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scrutiny: 0.7.2 -> 0.7.3
Date: Sun, 25 Feb 2024 10:07:00 +0000
Message-ID: <291324.patch.2ca773f986ad@nixpkgs.nixlore.dev>
In-Reply-To: <291324@nixpkgs.nixlore.dev>
References: <291324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291324/commits/2ca773f986ad10591015ca49352500b8b1553922
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scrutiny/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scrutiny/package.nix b/pkgs/by-name/sc/scrutiny/package.nix
index 5ca6a86e9dc1..0abe624af53d 100644
--- a/pkgs/by-name/sc/scrutiny/package.nix
+++ b/pkgs/by-name/sc/scrutiny/package.nix
@@ -6,13 +6,13 @@
 }:
 let
   pname = "scrutiny";
-  version = "0.7.2";
+  version = "0.7.3";
 
   src = fetchFromGitHub {
     owner = "AnalogJ";
     repo = "scrutiny";
     rev = "refs/tags/v${version}";
-    hash = "sha256-UYKi+WTsasUaE6irzMAHr66k7wXyec8FXc8AWjEk0qs=";
+    hash = "sha256-S7GW8z6EWB+5vntKew0+EDVqhun+Ae2//15dSIlfoSs=";
   };
 
   frontend = buildNpmPackage {
