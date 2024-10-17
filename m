From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] megatools: 1.11.0 -> 1.11.1
Date: Thu, 17 Oct 2024 08:17:40 +0000
Message-ID: <349234.patch.285787a445d4@nixpkgs.nixlore.dev>
In-Reply-To: <349234@nixpkgs.nixlore.dev>
References: <349234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349234/commits/285787a445d4a1df0e405f10a63062fbfdf66409
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/megatools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/megatools/package.nix b/pkgs/by-name/me/megatools/package.nix
index 6e744f5d4b89..aaf0549e8fd6 100644
--- a/pkgs/by-name/me/megatools/package.nix
+++ b/pkgs/by-name/me/megatools/package.nix
@@ -15,12 +15,12 @@
 
 stdenv.mkDerivation rec {
   pname = "megatools";
-  version = "1.11.0";
+  version = "1.11.1";
 
   src = fetchgit {
     url = "https://megous.com/git/megatools";
     rev = version;
-    sha256 = "sha256-Q9hMJBQBenufubbmeAw8Q8w+Oo+UcZLWathKNDwTv3s=";
+    sha256 = "sha256-AdvQqaRTsKTqdfNfFiWtA9mIPVGuui+Ru9TUARVG0+Q=";
   };
 
   nativeBuildInputs = [
