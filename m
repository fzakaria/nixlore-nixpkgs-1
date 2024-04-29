From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] hysteria: add Guanran928 as maintainer
Date: Mon, 29 Apr 2024 02:03:59 +0000
Message-ID: <307601.patch.48b31f03209b@nixpkgs.nixlore.dev>
In-Reply-To: <307601@nixpkgs.nixlore.dev>
References: <307601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307601/commits/48b31f03209b016e8077de7a18531e140fc1bab6
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hysteria/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hy/hysteria/package.nix b/pkgs/by-name/hy/hysteria/package.nix
index 411fc494aba2..058e7623946b 100644
--- a/pkgs/by-name/hy/hysteria/package.nix
+++ b/pkgs/by-name/hy/hysteria/package.nix
@@ -49,7 +49,10 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/apernet/hysteria";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ oluceps ];
+    maintainers = with lib.maintainers; [
+      oluceps
+      Guanran928
+    ];
     mainProgram = "hysteria";
   };
 })
