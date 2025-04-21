From: "Hadrian Lau" <118540129+udontur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] Update pkgs/by-name/os/ossdmk/package.nix
Date: Mon, 21 Apr 2025 09:22:10 +0000
Message-ID: <400495.patch.cb3074b54bf1@nixpkgs.nixlore.dev>
In-Reply-To: <400495@nixpkgs.nixlore.dev>
References: <400495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400495/commits/cb3074b54bf1161a4e598411e98f1b49e572ab8c
X-GitHub-Login: hhei48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: emaryn <197520219+emaryn@users.noreply.github.com>
---
 pkgs/by-name/os/ossdmk/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/os/ossdmk/package.nix b/pkgs/by-name/os/ossdmk/package.nix
index 5265c5f70705..4bfcb62352fd 100644
--- a/pkgs/by-name/os/ossdmk/package.nix
+++ b/pkgs/by-name/os/ossdmk/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
   runHook preInstall
 
     mkdir -p $out/bin
-    cp -r ./ossdmk $out/bin/ossdmk
+    install -Dm755 ./ossdmk $out/bin/ossdmk
   
   runHook postInstall
   '';
