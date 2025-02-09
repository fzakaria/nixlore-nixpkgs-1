From: "Viktor Illmer" <1476338+v-ji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] megatools: 1.11.1 -> 1.11.3
Date: Sun, 09 Feb 2025 11:23:37 +0000
Message-ID: <380603.patch.157acdac6fe9@nixpkgs.nixlore.dev>
In-Reply-To: <380603@nixpkgs.nixlore.dev>
References: <380603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380603/commits/157acdac6fe93334d56d883c871b393bf127d15f
X-GitHub-Login: v-ji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/megatools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/megatools/package.nix b/pkgs/by-name/me/megatools/package.nix
index 0f303363ca2f..38692cec9e10 100644
--- a/pkgs/by-name/me/megatools/package.nix
+++ b/pkgs/by-name/me/megatools/package.nix
@@ -16,12 +16,12 @@
 
 stdenv.mkDerivation rec {
   pname = "megatools";
-  version = "1.11.1";
+  version = "1.11.3";
 
   src = fetchgit {
-    url = "https://megous.com/git/megatools";
+    url = "https://xff.cz/git/megatools";
     rev = version;
-    sha256 = "sha256-AdvQqaRTsKTqdfNfFiWtA9mIPVGuui+Ru9TUARVG0+Q=";
+    sha256 = "sha256-z2BUSNXl0u+28TzhLmNjcgNVLBmr3m+FuRWr8o/EINw=";
   };
 
   nativeBuildInputs = [
