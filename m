From: "Yo'av Moshe" <nixpkgs@yoavmoshe.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add bjesus as a clapboard maintainer
Date: Fri, 10 Jan 2025 16:48:46 +0000
Message-ID: <372706.patch.21d64196a122@nixpkgs.nixlore.dev>
In-Reply-To: <372706@nixpkgs.nixlore.dev>
References: <372706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372706/commits/21d64196a122f039a861e75c2a6297b87a37e362
X-GitHub-Login: bjesus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clapboard/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/clapboard/package.nix b/pkgs/by-name/cl/clapboard/package.nix
index 7b8948a6bdc8..0d03c5e82a65 100644
--- a/pkgs/by-name/cl/clapboard/package.nix
+++ b/pkgs/by-name/cl/clapboard/package.nix
@@ -21,7 +21,7 @@ rustPlatform.buildRustPackage rec {
     description = "Wayland clipboard manager that will make you clap";
     homepage = "https://github.com/bjesus/clapboard";
     license = licenses.mit;
-    maintainers = with maintainers; [ dit7ya ];
+    maintainers = with maintainers; [ dit7ya bjesus ];
     platforms = platforms.linux;
     mainProgram = "clapboard";
   };
