From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/30] fix(meta): Correct typo in license
Date: Mon, 30 Jun 2025 15:14:33 +0000
Message-ID: <421273.patch.ccb366183aef@nixpkgs.nixlore.dev>
In-Reply-To: <421273@nixpkgs.nixlore.dev>
References: <421273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421273/commits/ccb366183aefbc344104695df1e5a6e4a163a436
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theia-ide/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/th/theia-ide/package.nix b/pkgs/by-name/th/theia-ide/package.nix
index b92a29549e3a..a2f06253e7ef 100644
--- a/pkgs/by-name/th/theia-ide/package.nix
+++ b/pkgs/by-name/th/theia-ide/package.nix
@@ -296,7 +296,7 @@ stdenv.mkDerivation rec {
     downloadPage = "https://theia-ide.org/#theiaidedownload";
 
     # https://github.com/eclipse-theia/theia-ide/issues/389#issuecomment-2939298127
-    licence = with lib.licenses; [ mit gpl2Only epl20 ];
+    license = with lib.licenses; [ mit gpl2Only epl20 ];
     maintainers = with lib.maintainers; [ goyalyashpal ];
 
     ## Build-related meta information
