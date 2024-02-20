From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix: remove trailing whitespace
Date: Tue, 20 Feb 2024 12:30:05 +0000
Message-ID: <290187.patch.8459b3aa0854@nixpkgs.nixlore.dev>
In-Reply-To: <290187@nixpkgs.nixlore.dev>
References: <290187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290187/commits/8459b3aa085483ad4d0fca6394b022d6602bc97b
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/byobu/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/byobu/default.nix b/pkgs/tools/misc/byobu/default.nix
index 071a25316018..948325d73aaa 100644
--- a/pkgs/tools/misc/byobu/default.nix
+++ b/pkgs/tools/misc/byobu/default.nix
@@ -48,7 +48,7 @@ in stdenv.mkDerivation rec {
     done
 
     # Override the symlinks otherwise they mess with the wrapping
-    cp --remove-destination $out/bin/byobu $out/bin/byobu-screen                   
+    cp --remove-destination $out/bin/byobu $out/bin/byobu-screen
     cp --remove-destination $out/bin/byobu $out/bin/byobu-tmux
 
     for i in $out/bin/byobu*; do
