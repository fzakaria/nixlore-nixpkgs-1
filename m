From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] emacs: remove files and fileSpecs from handledArgs of elpaBuild
Date: Fri, 19 Jul 2024 14:46:30 +0000
Message-ID: <328453.patch.1c8266eb75ca@nixpkgs.nixlore.dev>
In-Reply-To: <328453@nixpkgs.nixlore.dev>
References: <328453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328453/commits/1c8266eb75caecd8de37ed6818488f271b9b1e33
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These two are not used nowadays.
---
 pkgs/applications/editors/emacs/build-support/elpa.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/build-support/elpa.nix b/pkgs/applications/editors/emacs/build-support/elpa.nix
index a43578fd3936..6dd0c7f167c9 100644
--- a/pkgs/applications/editors/emacs/build-support/elpa.nix
+++ b/pkgs/applications/editors/emacs/build-support/elpa.nix
@@ -3,7 +3,7 @@
 { lib, stdenv, emacs, texinfo, writeText, gcc }:
 
 let
-  handledArgs = [ "files" "fileSpecs" "meta" ];
+  handledArgs = [ "meta" ];
   genericBuild = import ./generic.nix { inherit lib stdenv emacs texinfo writeText gcc; };
 
 in
