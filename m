From: "Loke Gustafsson" <lokegustafsson@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unrar: explicit `meta.mainProgram`
Date: Thu, 09 Nov 2023 13:28:36 +0000
Message-ID: <266463.patch.e77e16b45bc8@nixpkgs.nixlore.dev>
In-Reply-To: <266463@nixpkgs.nixlore.dev>
References: <266463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266463/commits/e77e16b45bc8728345412bd79e441504fdb39895
X-GitHub-Login: lokegustafsson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/archivers/unrar/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/archivers/unrar/default.nix b/pkgs/tools/archivers/unrar/default.nix
index ef458089e31a..9350a6fd1eed 100644
--- a/pkgs/tools/archivers/unrar/default.nix
+++ b/pkgs/tools/archivers/unrar/default.nix
@@ -54,6 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Utility for RAR archives";
     homepage = "https://www.rarlab.com/";
     license = licenses.unfreeRedistributable;
+    mainProgram = "unrar";
     maintainers = with maintainers; [ ehmry wegank ];
     platforms = platforms.all;
   };
