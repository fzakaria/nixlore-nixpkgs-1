From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smokeping: 2.8.2 -> 2.9.0
Date: Sat, 01 Mar 2025 01:54:35 +0000
Message-ID: <385974.patch.7518e27b7203@nixpkgs.nixlore.dev>
In-Reply-To: <385974@nixpkgs.nixlore.dev>
References: <385974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385974/commits/7518e27b72037eb16e650abf175fe0c0e1cd1e98
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smokeping/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sm/smokeping/package.nix b/pkgs/by-name/sm/smokeping/package.nix
index a2668529c690..e2aa68d9b739 100644
--- a/pkgs/by-name/sm/smokeping/package.nix
+++ b/pkgs/by-name/sm/smokeping/package.nix
@@ -12,10 +12,11 @@
 
 stdenv.mkDerivation rec {
   pname = "smokeping";
-  version = "2.8.2";
+  version = "2.9.0";
+
   src = fetchurl {
     url = "https://oss.oetiker.ch/smokeping/pub/smokeping-${version}.tar.gz";
-    sha256 = "sha256-KeYRGLRV4juWmtpfjiq0MtPi74fUr+LIbeSgPXGItuo=";
+    hash = "sha256-8b41v8zCuhyfdfdtIisptXAk7+icW1ZLhsGjfOLR3bE=";
   };
 
   patches = [
