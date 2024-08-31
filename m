From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-index: Add mainProgram
Date: Sat, 31 Aug 2024 23:32:05 +0000
Message-ID: <338694.patch.88c7b03ec9f3@nixpkgs.nixlore.dev>
In-Reply-To: <338694@nixpkgs.nixlore.dev>
References: <338694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338694/commits/88c7b03ec9f32f8f7fc2e026c179f94d62234b6e
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix-index/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/package-management/nix-index/default.nix b/pkgs/tools/package-management/nix-index/default.nix
index b4b8b0832094..053d73a53254 100644
--- a/pkgs/tools/package-management/nix-index/default.nix
+++ b/pkgs/tools/package-management/nix-index/default.nix
@@ -29,6 +29,7 @@ rustPlatform.buildRustPackage rec {
     description = "Files database for nixpkgs";
     homepage = "https://github.com/nix-community/nix-index";
     changelog = "https://github.com/nix-community/nix-index/blob/${src.rev}/CHANGELOG.md";
+    mainProgram = "nix-index";
     license = with licenses; [ bsd3 ];
     maintainers = with maintainers; [ bennofs figsoda ncfavier ];
   };
