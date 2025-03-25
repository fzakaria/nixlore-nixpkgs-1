From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iproute2: 6.13.0 -> 6.14.0
Date: Tue, 25 Mar 2025 16:10:38 +0000
Message-ID: <393121.patch.d2fe08f2651e@nixpkgs.nixlore.dev>
In-Reply-To: <393121@nixpkgs.nixlore.dev>
References: <393121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393121/commits/d2fe08f2651ef4b6055b561dc41db56641186943
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://lore.kernel.org/all/20250324092319.28d39f2f@hermes.local/T/

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/by-name/ip/iproute2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ip/iproute2/package.nix b/pkgs/by-name/ip/iproute2/package.nix
index ab192d828ea3..f2fa309289f8 100644
--- a/pkgs/by-name/ip/iproute2/package.nix
+++ b/pkgs/by-name/ip/iproute2/package.nix
@@ -17,11 +17,11 @@
 
 stdenv.mkDerivation rec {
   pname = "iproute2";
-  version = "6.13.0";
+  version = "6.14.0";
 
   src = fetchurl {
     url = "mirror://kernel/linux/utils/net/${pname}/${pname}-${version}.tar.xz";
-    hash = "sha256-pDqkMzjYgrRNAeVJ8/EFqSrp/uoyqC+uRaiOekkwKBk=";
+    hash = "sha256-ptI1iBUAllkcPQD8J6MkqC7nHXoanup4313xetm4Rh8=";
   };
 
   patches = [
