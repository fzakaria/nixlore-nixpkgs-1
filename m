From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] numbat: add myself as maintainer
Date: Mon, 13 Nov 2023 14:08:30 +0000
Message-ID: <267218.patch.d992fbfdb6c7@nixpkgs.nixlore.dev>
In-Reply-To: <267218@nixpkgs.nixlore.dev>
References: <267218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267218/commits/d992fbfdb6c7431669f8d88e28c154790c260416
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numbat/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nu/numbat/package.nix b/pkgs/by-name/nu/numbat/package.nix
index ba8d931280a4..c658fd593064 100644
--- a/pkgs/by-name/nu/numbat/package.nix
+++ b/pkgs/by-name/nu/numbat/package.nix
@@ -45,6 +45,6 @@ rustPlatform.buildRustPackage rec {
     changelog = "https://github.com/sharkdp/numbat/releases/tag/v${version}";
     license = with licenses; [ asl20 mit ];
     mainProgram = "numbat";
-    maintainers = with maintainers; [ giomf ];
+    maintainers = with maintainers; [ giomf atemu ];
   };
 }
