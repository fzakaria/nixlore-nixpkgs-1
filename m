From: "alyaeanyx" <alyaeanyx@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odyssey: mark as broken
Date: Sat, 17 May 2025 19:47:03 +0000
Message-ID: <408110.patch.41df60131850@nixpkgs.nixlore.dev>
In-Reply-To: <408110@nixpkgs.nixlore.dev>
References: <408110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408110/commits/41df6013185013dda968b0ce4db5d5da224a950b
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odyssey/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/od/odyssey/package.nix b/pkgs/by-name/od/odyssey/package.nix
index 39766cf81224..93216a49366a 100644
--- a/pkgs/by-name/od/odyssey/package.nix
+++ b/pkgs/by-name/od/odyssey/package.nix
@@ -52,5 +52,6 @@ stdenv.mkDerivation rec {
     maintainers = [ ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "odyssey";
+    broken = true;
   };
 }
