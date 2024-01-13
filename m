From: "Asmir A" <asmir.abdulahovic@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stm32cubemx: change platforms from all to x86_64-linux
Date: Sat, 13 Jan 2024 23:00:23 +0000
Message-ID: <280833.patch.2769038b99d9@nixpkgs.nixlore.dev>
In-Reply-To: <280833@nixpkgs.nixlore.dev>
References: <280833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280833/commits/2769038b99d9381f9e14589eea17b1edf894e449
X-GitHub-Login: asmir-abdulahovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/embedded/stm32/stm32cubemx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/embedded/stm32/stm32cubemx/default.nix b/pkgs/development/embedded/stm32/stm32cubemx/default.nix
index f85167e7a4cc..4bcad690bbbd 100644
--- a/pkgs/development/embedded/stm32/stm32cubemx/default.nix
+++ b/pkgs/development/embedded/stm32/stm32cubemx/default.nix
@@ -79,7 +79,7 @@ let
       sourceProvenance = with sourceTypes; [ binaryBytecode ];
       license = licenses.unfree;
       maintainers = with maintainers; [ angaz wucke13 ];
-      platforms = platforms.all;
+      platforms = [ "x86_64-linux" ];
     };
   };
   in
