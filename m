From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v4l-utils: 1.24.1 -> 1.30.0
Date: Tue, 20 May 2025 02:23:07 +0000
Message-ID: <408927.patch.f8c67945e19f@nixpkgs.nixlore.dev>
In-Reply-To: <408927@nixpkgs.nixlore.dev>
References: <408927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408927/commits/f8c67945e19f88e8dce61e738cc9c366e83c852a
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.linuxtv.org/v4l-utils.git/plain/ChangeLog?h=v4l-utils-1.30.0

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/os-specific/linux/v4l-utils/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/v4l-utils/default.nix b/pkgs/os-specific/linux/v4l-utils/default.nix
index 293af1492198..17916a583234 100644
--- a/pkgs/os-specific/linux/v4l-utils/default.nix
+++ b/pkgs/os-specific/linux/v4l-utils/default.nix
@@ -25,11 +25,11 @@ in
 # we need to use stdenv.mkDerivation in order not to pollute the libv4l’s closure with Qt
 stdenv.mkDerivation rec {
   pname = "v4l-utils";
-  version = "1.24.1";
+  version = "1.30.0";
 
   src = fetchurl {
-    url = "https://linuxtv.org/downloads/${pname}/${pname}-${version}.tar.bz2";
-    hash = "sha256-y7f+imMH9c5TOgXN7XC7k8O6BjlaubbQB+tTt12AX1s=";
+    url = "https://linuxtv.org/downloads/${pname}/${pname}-${version}.tar.xz";
+    hash = "sha256-uEV8hckt09kZXfatGBWTDfWplwBJSouCHFzclRY2kwY=";
   };
 
   outputs = [ "out" ] ++ lib.optional withUtils "lib" ++ [ "dev" ];
