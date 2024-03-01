From: "Cryolitia" <Cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warp-terminal: 0.2024.02.20.08.01.stable_01 -> 0.2024.02.27.08.01.stable_03
Date: Fri, 01 Mar 2024 12:26:25 +0000
Message-ID: <292565.patch.35904829cdff@nixpkgs.nixlore.dev>
In-Reply-To: <292565@nixpkgs.nixlore.dev>
References: <292565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292565/commits/35904829cdffaee82ab69fce614beaccd6d7481c
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/warp-terminal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/warp-terminal/package.nix b/pkgs/by-name/wa/warp-terminal/package.nix
index e2f0b4d275ef..a53fa35a6cea 100644
--- a/pkgs/by-name/wa/warp-terminal/package.nix
+++ b/pkgs/by-name/wa/warp-terminal/package.nix
@@ -17,13 +17,13 @@
 
 let
 pname = "warp-terminal";
-version = "0.2024.02.20.08.01.stable_01";
+version = "0.2024.02.27.08.01.stable_03";
 
 linux = stdenv.mkDerivation (finalAttrs:  {
   inherit pname version meta;
   src = fetchurl {
     url = "https://releases.warp.dev/stable/v${finalAttrs.version}/warp-terminal-v${finalAttrs.version}-1-x86_64.pkg.tar.zst";
-    hash = "sha256-L8alnqSE4crrDozRfPaAAMkLc+5+8d9XBKd5ddsxmD0=";
+    hash = "sha256-CUCV1Oc1KV7MmY3enBt0z5a69zmfUMWlDcijZxuq/ck=";
   };
 
   sourceRoot = ".";
@@ -68,7 +68,7 @@ darwin = stdenvNoCC.mkDerivation (finalAttrs: {
   inherit pname version meta;
   src = fetchurl {
     url = "https://releases.warp.dev/stable/v${finalAttrs.version}/Warp.dmg";
-    hash = "sha256-tFtoD8URMFfJ3HRkyKStuDStFkoRIV97y9kV4pbDPro=";
+    hash = "sha256-2nVeuVSkrakE5TolgPysILQ7F62uY37EnH8NQ+gsMyg=";
   };
 
   sourceRoot = ".";
