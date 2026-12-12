From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reqable: 3.3.17 -> 3.3.19
Date: Sat, 12 Dec 2026 06:28:59 +0000
Message-ID: <601178.patch.e0e4e4093730@nixpkgs.nixlore.dev>
In-Reply-To: <601178@nixpkgs.nixlore.dev>
References: <601178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601178/commits/e0e4e4093730f51f0dc53e112808769e2c6bf187
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reqable/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/reqable/package.nix b/pkgs/by-name/re/reqable/package.nix
index a38566fbe0c2..24f1177558db 100644
--- a/pkgs/by-name/re/reqable/package.nix
+++ b/pkgs/by-name/re/reqable/package.nix
@@ -28,11 +28,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "reqable";
-  version = "3.3.17";
+  version = "3.3.19";
 
   src = fetchurl {
     url = "https://github.com/reqable/reqable-app/releases/download/${finalAttrs.version}/reqable-app-linux-x86_64.deb";
-    hash = "sha256-XXoR7/LEqL4t4CxldDqNiQAXRXL/rXiwptRJ504t4Iw=";
+    hash = "sha256-BnxWbtNRvROa0Nz2uo+WU3C+5rcmZP2sacDgtCTg7xc=";
   };
 
   nativeBuildInputs = [
