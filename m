From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mattermost: 7.8.12 -> 7.8.13
Date: Sun, 05 Nov 2023 00:59:54 +0000
Message-ID: <265549.patch.3638659d66af@nixpkgs.nixlore.dev>
In-Reply-To: <265549@nixpkgs.nixlore.dev>
References: <265549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265549/commits/3638659d66af2b978144f0e1174abf77aef94ae8
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mattermost/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/mattermost/default.nix b/pkgs/servers/mattermost/default.nix
index f43dde2c702f..57c7091fa974 100644
--- a/pkgs/servers/mattermost/default.nix
+++ b/pkgs/servers/mattermost/default.nix
@@ -7,21 +7,21 @@
 
 buildGoModule rec {
   pname = "mattermost";
-  version = "7.8.12";
+  version = "7.8.13";
 
   src = fetchFromGitHub {
     owner = "mattermost";
     repo = "mattermost-server";
     rev = "v${version}";
-    hash = "sha256-VEEm4G0867NzavjdpCP5bDJEnp4NdnUPHCcAS0cox5Q=";
+    hash = "sha256-l7uJZJe5t3Ve/JeSx93zQXCHlKpLwRNvo3ja5RgpOk4=";
   };
 
   webapp = fetchurl {
     url = "https://releases.mattermost.com/${version}/mattermost-${version}-linux-amd64.tar.gz";
-    hash = "sha256-gpa0jTz6dk6WFCrIo0htchEqX//wTm4mgN8yVWbSIEw=";
+    hash = "sha256-vYfxRkN4CU1645u7L+isUtJVMBV7Suoz6gKzbYJ4PvM=";
   };
 
-  vendorHash = "sha256-VvGLYOESyoBpFmIibHWxazliHcscMxf3KcQ46NQ4syk=";
+  vendorHash = "sha256-gAAJIShw4SyJqOdhnATnOpn8YwkkGHEV3jD9FUhNIos=";
 
   subPackages = [ "cmd/mattermost" ];
 
