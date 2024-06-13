From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] megatools: 1.11.0 -> 1.11.1
Date: Thu, 13 Jun 2024 09:47:42 +0000
Message-ID: <319532.patch.58c599c23ddb@nixpkgs.nixlore.dev>
In-Reply-To: <319532@nixpkgs.nixlore.dev>
References: <319532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319532/commits/58c599c23ddb4bd6dc11bf7adb90202902b497c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/megatools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/megatools/default.nix b/pkgs/tools/networking/megatools/default.nix
index 2fbd7e88466b..a3031f6c8780 100644
--- a/pkgs/tools/networking/megatools/default.nix
+++ b/pkgs/tools/networking/megatools/default.nix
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
