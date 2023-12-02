From: "arthsmn" <arth.sh@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taler: fix hash
Date: Sat, 02 Dec 2023 13:42:36 +0000
Message-ID: <271667.patch.d6600f0e79f2@nixpkgs.nixlore.dev>
In-Reply-To: <271667@nixpkgs.nixlore.dev>
References: <271667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271667/commits/d6600f0e79f2177ea97762628f4c77aea03410c2
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/taler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/taler/default.nix b/pkgs/applications/networking/taler/default.nix
index 6ba4bac67fcb..71148c03a4c1 100644
--- a/pkgs/applications/networking/taler/default.nix
+++ b/pkgs/applications/networking/taler/default.nix
@@ -9,7 +9,7 @@ let
   taler-wallet-core = fetchgit {
     url = "https://git.taler.net/wallet-core.git";
     rev = "v${version}";
-    sha256 = "sha256-uwbgIzSjLN+KQCY134VfnCuBEtvCO3a6mEw++HoZDHs=";
+    sha256 = "sha256-oL8vi8gxPjKxRpioMs0GLvkzlTkrm1kyvhsXOgrtvVQ=";
   };
 in rec {
   taler-exchange = stdenv.mkDerivation rec {
@@ -24,7 +24,7 @@ in rec {
       # "Server does not allow request for unadvertised object"
       deepClone = true;
       fetchSubmodules = true;
-      sha256 = "sha256-txWwW5vqTblNgVIXdDkpNNZOXpY0udMaz4Wog1GobzE=";
+      sha256 = "sha256-0h+5g73A5dZhC8FgIYMOuUkd9GdQrYfTQVQ3jW+tsmw=";
     };
 
     nativeBuildInputs = [
