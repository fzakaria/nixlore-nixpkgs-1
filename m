From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meshoptimizer: add bouk to maintainers
Date: Fri, 22 Nov 2024 16:55:16 +0000
Message-ID: <358198.patch.8acb39b5a75c@nixpkgs.nixlore.dev>
In-Reply-To: <358198@nixpkgs.nixlore.dev>
References: <358198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358198/commits/8acb39b5a75cb882f72c16c7c78e7611002c49cc
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meshoptimizer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/meshoptimizer/package.nix b/pkgs/by-name/me/meshoptimizer/package.nix
index c632932e5a53..60d1e27e76a5 100644
--- a/pkgs/by-name/me/meshoptimizer/package.nix
+++ b/pkgs/by-name/me/meshoptimizer/package.nix
@@ -33,7 +33,7 @@ in stdenv.mkDerivation rec {
     description = "Mesh optimization library that makes meshes smaller and faster to render";
     homepage = "https://github.com/zeux/meshoptimizer";
     license = licenses.mit;
-    maintainers = [ maintainers.lillycham ];
+    maintainers = with maintainers; [ bouk lillycham ];
     platforms = platforms.all;
     mainProgram = "gltfpack";
   };
