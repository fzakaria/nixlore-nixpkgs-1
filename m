From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uncrustify: 0.80.1 -> 0.81.0
Date: Sat, 17 May 2025 18:48:16 +0000
Message-ID: <408094.patch.c4aaaf104dc5@nixpkgs.nixlore.dev>
In-Reply-To: <408094@nixpkgs.nixlore.dev>
References: <408094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408094/commits/c4aaaf104dc5e00234449f5e343e53c8434252dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/uncrustify/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/uncrustify/package.nix b/pkgs/by-name/un/uncrustify/package.nix
index 8d9c67b7c2f2..c9ab468a1809 100644
--- a/pkgs/by-name/un/uncrustify/package.nix
+++ b/pkgs/by-name/un/uncrustify/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "uncrustify";
-  version = "0.80.1";
+  version = "0.81.0";
 
   src = fetchFromGitHub {
     owner = "uncrustify";
     repo = "uncrustify";
     rev = "uncrustify-${version}";
-    sha256 = "sha256-SsPuqPyv3IFjYtAqANjzK8cdTGsyGBXVLzGWEUl28dg=";
+    sha256 = "sha256-8KTsrXUYOfqsWSGBAl0mZpGOYr+duFrRB0ITmq2Auqg=";
   };
 
   nativeBuildInputs = [
