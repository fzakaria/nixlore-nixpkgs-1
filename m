From: "Brian McGee" <brian@bmcgee.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dart: set meta.mainProgram
Date: Tue, 17 Sep 2024 08:04:41 +0000
Message-ID: <342479.patch.8b605d7d4886@nixpkgs.nixlore.dev>
In-Reply-To: <342479@nixpkgs.nixlore.dev>
References: <342479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342479/commits/8b605d7d48862e690c3dfcfff6bba6430d438027
X-GitHub-Login: brianmcgee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dart/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/dart/default.nix b/pkgs/development/compilers/dart/default.nix
index 0b21122b035e..9a08b3d51732 100644
--- a/pkgs/development/compilers/dart/default.nix
+++ b/pkgs/development/compilers/dart/default.nix
@@ -64,6 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
       with C-style syntax. It offers compilation to JavaScript, interfaces,
       mixins, abstract classes, reified generics, and optional typing.
     '';
+    mainProgram = "dart";
     platforms = [ "x86_64-linux" "i686-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.bsd3;
