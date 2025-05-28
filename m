From: "XBagon" <xbagon@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] davinci-resolve: add XBagon to maintainers
Date: Wed, 28 May 2025 20:45:51 +0000
Message-ID: <411887.patch.f2d9cad8793a@nixpkgs.nixlore.dev>
In-Reply-To: <411887@nixpkgs.nixlore.dev>
References: <411887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411887/commits/f2d9cad8793afeb99988095af8c753999562a41d
X-GitHub-Login: XBagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/davinci-resolve/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index 9759f6c0a3cf..3bd7713bd581 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -302,6 +302,7 @@ buildFHSEnv {
       amarshall
       jshcmpbll
       orivej
+      XBagon
     ];
     platforms = [ "x86_64-linux" ];
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
