From: "Tom Tarpey" <tomtarpeydev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logmein-hamachi: fix wrong base address (www.vpn.net -> vpn.net)
Date: Mon, 23 Oct 2023 16:33:13 +0000
Message-ID: <262973.patch.1f6ea16432ee@nixpkgs.nixlore.dev>
In-Reply-To: <262973@nixpkgs.nixlore.dev>
References: <262973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262973/commits/1f6ea16432ee53aa3cc817a8a1fb439413e40bbd
X-GitHub-Login: decagondev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/logmein-hamachi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/logmein-hamachi/default.nix b/pkgs/tools/networking/logmein-hamachi/default.nix
index 30a400df0a1a..aef393c91937 100644
--- a/pkgs/tools/networking/logmein-hamachi/default.nix
+++ b/pkgs/tools/networking/logmein-hamachi/default.nix
@@ -17,7 +17,7 @@ in stdenv.mkDerivation rec {
   version = "2.1.0.203";
 
   src = fetchurl {
-    url = "https://www.vpn.net/installers/${pname}-${version}-${arch}.tgz";
+    url = "https://vpn.net/installers/${pname}-${version}-${arch}.tgz";
     inherit sha256;
   };
 
