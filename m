From: "Mikael Fangel" <34864484+MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nwjs: add mainprogram
Date: Tue, 26 Dec 2023 20:42:08 +0000
Message-ID: <276962.patch.e78074e2866b@nixpkgs.nixlore.dev>
In-Reply-To: <276962@nixpkgs.nixlore.dev>
References: <276962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276962/commits/e78074e2866b7e1d89082ea50838dcb6b99b6715
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 80340d2b5f9a2d42989bf51f94de83672be63c5e)
---
 pkgs/development/tools/nwjs/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
index 000910c7c6a7..cb230651e0b3 100644
--- a/pkgs/development/tools/nwjs/default.nix
+++ b/pkgs/development/tools/nwjs/default.nix
@@ -129,6 +129,7 @@ stdenv.mkDerivation {
     platforms = [ "i686-linux" "x86_64-linux" ];
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     maintainers = [ maintainers.mikaelfangel ];
+    mainProgram = "nw";
     license = licenses.bsd3;
   };
 }
