From: "Cassie Cheung" <me@soopy.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] anubis: add soopyc as maintainer
Date: Fri, 28 Mar 2025 11:02:50 +0000
Message-ID: <393970.patch.2572bdb8c76f@nixpkgs.nixlore.dev>
In-Reply-To: <393970@nixpkgs.nixlore.dev>
References: <393970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393970/commits/2572bdb8c76fcfad398c325e8ee5cdf3b1ad83aa
X-GitHub-Login: soopyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anubis/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/anubis/package.nix b/pkgs/by-name/an/anubis/package.nix
index 75685a81d528..b5282ed05206 100644
--- a/pkgs/by-name/an/anubis/package.nix
+++ b/pkgs/by-name/an/anubis/package.nix
@@ -43,7 +43,10 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/TecharoHQ/anubis/";
     changelog = "https://github.com/TecharoHQ/anubis/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ knightpp ];
+    maintainers = with lib.maintainers; [
+      knightpp
+      soopyc
+    ];
     mainProgram = "anubis";
   };
 })
