From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cutemaze: 1.3.4 -> 1.3.5
Date: Sat, 15 Feb 2025 01:23:39 +0000
Message-ID: <382185.patch.bff27deb00e1@nixpkgs.nixlore.dev>
In-Reply-To: <382185@nixpkgs.nixlore.dev>
References: <382185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382185/commits/bff27deb00e191cf249b7faec03108e2a9aec50d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cutemaze/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/cutemaze/default.nix b/pkgs/games/cutemaze/default.nix
index 348414d96144..434e25de23ea 100644
--- a/pkgs/games/cutemaze/default.nix
+++ b/pkgs/games/cutemaze/default.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation rec {
   pname = "cutemaze";
-  version = "1.3.4";
+  version = "1.3.5";
 
   src = fetchurl {
     url = "https://gottcode.org/cutemaze/cutemaze-${version}.tar.bz2";
-    hash = "sha256-DKWg/wuWSsjs9dkJlanIxQhVWpebWRx5h6SRi5yFm84=";
+    hash = "sha256-a+QIOD0TB0AGnqIUgtkMBZuPUCQbXp4NtZ6b0vk/J0c=";
   };
 
   nativeBuildInputs = [
