From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ineffassign: add bot-wxt1221 as maintainers
Date: Tue, 22 Oct 2024 03:55:01 +0000
Message-ID: <350398.patch.e8aa0985c165@nixpkgs.nixlore.dev>
In-Reply-To: <350398@nixpkgs.nixlore.dev>
References: <350398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350398/commits/e8aa0985c165e6856cebd924c1347bfcc53be289
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/ineffassign/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/ineffassign/package.nix b/pkgs/by-name/in/ineffassign/package.nix
index 5d61f34664c5..0c452b8880b3 100644
--- a/pkgs/by-name/in/ineffassign/package.nix
+++ b/pkgs/by-name/in/ineffassign/package.nix
@@ -28,6 +28,6 @@ buildGoModule rec {
     mainProgram = "ineffassign";
     homepage = "https://github.com/gordonklaus/ineffassign";
     license = licenses.mit;
-    maintainers = with maintainers; [ kalbasit ];
+    maintainers = with maintainers; [ kalbasit bot-wxt1221 ];
   };
 }
