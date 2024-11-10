From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pflask: add bot-wxt1221 as maintainers
Date: Sun, 10 Nov 2024 08:30:21 +0000
Message-ID: <354944.patch.bfa332cb9fc1@nixpkgs.nixlore.dev>
In-Reply-To: <354944@nixpkgs.nixlore.dev>
References: <354944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354944/commits/bfa332cb9fc1e7ff45608ef1cdf94f5e20ac9d28
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pf/pflask/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pf/pflask/package.nix b/pkgs/by-name/pf/pflask/package.nix
index 3ca204b709c8..1596498cd9ac 100644
--- a/pkgs/by-name/pf/pflask/package.nix
+++ b/pkgs/by-name/pf/pflask/package.nix
@@ -7,13 +7,13 @@
   wafHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation ({
   pname = "pflask";
   version = "unstable-2018-01-23";
 
   src = fetchFromGitHub {
     owner = "ghedo";
-    repo = pname;
+    repo = "pflask";
     rev = "9ac31ffe2ed29453218aac89ae992abbd6e7cc69";
     hash = "sha256-bAKPUj/EipZ98kHbZiFZZI3hLVMoQpCrYKMmznpSDhg=";
   };
@@ -44,6 +44,6 @@ stdenv.mkDerivation rec {
     homepage = "https://ghedo.github.io/pflask/";
     license = lib.licenses.bsd2;
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
   };
-}
+})
