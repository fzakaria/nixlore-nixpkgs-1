From: "Hadrian Lau" <118540129+udontur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Update pkgs/by-name/os/ossdmk/package.nix
Date: Mon, 21 Apr 2025 09:22:09 +0000
Message-ID: <400495.patch.52a71deb0ec6@nixpkgs.nixlore.dev>
In-Reply-To: <400495@nixpkgs.nixlore.dev>
References: <400495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400495/commits/52a71deb0ec69cfd477abab7859868e452233223
X-GitHub-Login: hhei48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: emaryn <197520219+emaryn@users.noreply.github.com>
---
 pkgs/by-name/os/ossdmk/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/os/ossdmk/package.nix b/pkgs/by-name/os/ossdmk/package.nix
index c1051f1cdb9b..5265c5f70705 100644
--- a/pkgs/by-name/os/ossdmk/package.nix
+++ b/pkgs/by-name/os/ossdmk/package.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
 
     mkdir -p $out/bin
     cp -r ./ossdmk $out/bin/ossdmk
+  
+  runHook postInstall
   '';
 
   meta = {
