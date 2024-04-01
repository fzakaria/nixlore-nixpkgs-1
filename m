From: "A1ca7raz" <7345998+A1ca7raz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sierra-breeze-enhanced: add A1ca7raz to maintainers
Date: Mon, 01 Apr 2024 15:43:22 +0000
Message-ID: <300723.patch.3fb84cd7f052@nixpkgs.nixlore.dev>
In-Reply-To: <300723@nixpkgs.nixlore.dev>
References: <300723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300723/commits/3fb84cd7f05280d608b9821c95f723b78d7a1315
X-GitHub-Login: A1ca7raz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../themes/kwin-decorations/sierra-breeze-enhanced/default.nix  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix b/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix
index 7aa678cff70b..156d8aaaf907 100644
--- a/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix
+++ b/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix
@@ -39,6 +39,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/kupiqu/SierraBreezeEnhanced";
     changelog = "https://github.com/kupiqu/SierraBreezeEnhanced/releases/tag/V${version}";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ A1ca7raz ];
   };
 }
