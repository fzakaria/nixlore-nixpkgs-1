From: "John Lago" <750845+Lagoja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] devbox: add lagoja to maintainers
Date: Fri, 27 Oct 2023 18:27:31 +0000
Message-ID: <263830.patch.f27bb8d7b61a@nixpkgs.nixlore.dev>
In-Reply-To: <263830@nixpkgs.nixlore.dev>
References: <263830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263830/commits/f27bb8d7b61a43406d8fcca80e3b3bb7576171a9
X-GitHub-Login: Lagoja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/devbox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/devbox/default.nix b/pkgs/development/tools/devbox/default.nix
index d51520a42c37..b2ea100a48e2 100644
--- a/pkgs/development/tools/devbox/default.nix
+++ b/pkgs/development/tools/devbox/default.nix
@@ -38,6 +38,6 @@ buildGoModule rec {
     description = "Instant, easy, predictable shells and containers.";
     homepage = "https://www.jetpack.io/devbox";
     license = licenses.asl20;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = with maintainers; [ urandom lagoja ];
   };
 }
