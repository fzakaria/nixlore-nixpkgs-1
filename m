From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claws-mail: 4.3.0 -> 4.3.1
Date: Tue, 25 Feb 2025 00:58:59 +0000
Message-ID: <384914.patch.3d995af9d3c9@nixpkgs.nixlore.dev>
In-Reply-To: <384914@nixpkgs.nixlore.dev>
References: <384914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384914/commits/3d995af9d3c944227d0a31f1b55a1f82c7bfda03
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claws-mail/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/claws-mail/package.nix b/pkgs/by-name/cl/claws-mail/package.nix
index fab432500bda..42d0f5ab2914 100644
--- a/pkgs/by-name/cl/claws-mail/package.nix
+++ b/pkgs/by-name/cl/claws-mail/package.nix
@@ -275,11 +275,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "claws-mail";
-  version = "4.3.0";
+  version = "4.3.1";
 
   src = fetchurl {
     url = "https://claws-mail.org/download.php?file=releases/claws-mail-${version}.tar.xz";
-    hash = "sha256-ldwdiI65FvAoRn+gw8v0W6/2Z4eTt7+zX6u6Ap1YHOE=";
+    hash = "sha256-2K3yEMdnq1glLfxas8aeYD1//bcoGh4zQNLYYGL0aKY=";
   };
 
   outputs = [
