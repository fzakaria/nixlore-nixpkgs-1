From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vlc-bin: add pcasaretto to meta.maintainers
Date: Sun, 25 Feb 2024 18:46:02 +0000
Message-ID: <291405.patch.a7a387677375@nixpkgs.nixlore.dev>
In-Reply-To: <291405@nixpkgs.nixlore.dev>
References: <291405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291405/commits/a7a387677375e36144a12574a35a32663e9523ad
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As seen in https://github.com/NixOS/nixpkgs/pull/291405#discussion_r1507465727
---
 pkgs/by-name/vl/vlc-bin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vl/vlc-bin/package.nix b/pkgs/by-name/vl/vlc-bin/package.nix
index 7163bf2675f6..d986353a2bda 100644
--- a/pkgs/by-name/vl/vlc-bin/package.nix
+++ b/pkgs/by-name/vl/vlc-bin/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     downloadPage = "https://www.videolan.org/vlc/download-macosx.html";
     license = lib.licenses.lgpl21Plus;
     mainProgram = "vlc";
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ pcasaretto ];
     platforms = lib.systems.inspect.patternLogicalAnd
       (lib.systems.inspect.patterns.isDarwin)
       (({
