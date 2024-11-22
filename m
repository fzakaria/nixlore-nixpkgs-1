From: "Meghea Iulian" <iulian.meghea@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ludusavi: add megheaiulian as maintainer
Date: Fri, 22 Nov 2024 06:47:31 +0000
Message-ID: <358080.patch.61f4f1721d47@nixpkgs.nixlore.dev>
In-Reply-To: <358080@nixpkgs.nixlore.dev>
References: <358080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358080/commits/61f4f1721d4750cf979b956c8350eb40bdf3cc1e
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/ludusavi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lu/ludusavi/package.nix b/pkgs/by-name/lu/ludusavi/package.nix
index 28388860f544..b65b7cb078e4 100644
--- a/pkgs/by-name/lu/ludusavi/package.nix
+++ b/pkgs/by-name/lu/ludusavi/package.nix
@@ -109,7 +109,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/mtkennerly/ludusavi";
     changelog = "https://github.com/mtkennerly/ludusavi/blob/v${version}/CHANGELOG.md";
     license = licenses.mit;
-    maintainers = with maintainers; [ pasqui23 ];
+    maintainers = with maintainers; [ pasqui23 megheaiulian];
     mainProgram = "ludusavi";
   };
 }
