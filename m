From: "Gr-Nobel" <95166364+Gr-Nobel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update in package description of sxhkd
Date: Sat, 30 Dec 2023 05:06:09 +0000
Message-ID: <277653.patch.abd671b2fea5@nixpkgs.nixlore.dev>
In-Reply-To: <277653@nixpkgs.nixlore.dev>
References: <277653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277653/commits/abd671b2fea5d4e1eb010a24b06f79fe8caf844c
X-GitHub-Login: Gr-Nobel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I searched for the program a lot.but couldn't find it.
now with the updated description it might be searchable.
---
 pkgs/by-name/sx/sxhkd/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sx/sxhkd/package.nix b/pkgs/by-name/sx/sxhkd/package.nix
index ea688c23e714..051080c87094 100644
--- a/pkgs/by-name/sx/sxhkd/package.nix
+++ b/pkgs/by-name/sx/sxhkd/package.nix
@@ -47,7 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
   makeFlags = [ "PREFIX=$(out)" ];
 
   meta = {
-    description = "Simple X hotkey daemon";
+    description = "Simple X hotkey daemon. Help you set custom keybinding or keyboard shortcuts to open apps, run terminal commands. 
+It rc file is usable any distribution . So , your shortcuts are safe and reproducable in any other WindowManager or Desktop Manager when you are changing it. ";
     homepage = "https://github.com/baskerville/sxhkd";
     license = lib.licenses.bsd2;
     mainProgram = "sxhkd";
