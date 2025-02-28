From: "antipatico" <antipatico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] balatro: 1.0.1n -> 1.0.1o
Date: Fri, 28 Feb 2025 19:31:12 +0000
Message-ID: <385878.patch.47d6267828b0@nixpkgs.nixlore.dev>
In-Reply-To: <385878@nixpkgs.nixlore.dev>
References: <385878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385878/commits/47d6267828b0b5a2688def52a048382fb067a910
X-GitHub-Login: antipatico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/balatro/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/balatro/package.nix b/pkgs/by-name/ba/balatro/package.nix
index 181cd305411b..473c70260ae7 100644
--- a/pkgs/by-name/ba/balatro/package.nix
+++ b/pkgs/by-name/ba/balatro/package.nix
@@ -12,12 +12,12 @@
   withLinuxPatch ? true,
 }:
 let
-  version = "1.0.1n";
+  version = "1.0.1o";
   balatroExe = requireFile {
     name = "Balatro-${version}.exe";
     url = "https://store.steampowered.com/app/2379780/Balatro/";
     # Use `nix hash file --sri --type sha256` to get the correct hash
-    hash = "sha256-mJ5pL+Qj3+ldOLFcQc64dM0edTeQSePIYpp5EuwxKXo=";
+    hash = "sha256-DXX+FkrM8zEnNNSzesmHiN0V8Ljk+buLf5DE5Z3pP0c=";
   };
 in
 stdenv.mkDerivation {
