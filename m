From: "Cassie Cheung" <me@soopy.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] anubis: add soopyc as maintainer
Date: Wed, 23 Apr 2025 11:31:51 +0000
Message-ID: <401104.patch.d84ae1dd4563@nixpkgs.nixlore.dev>
In-Reply-To: <401104@nixpkgs.nixlore.dev>
References: <401104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401104/commits/d84ae1dd456320a5bc67197f8cf9f8adcbf9506a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2572bdb8c76fcfad398c325e8ee5cdf3b1ad83aa)
---
 pkgs/by-name/an/anubis/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/anubis/package.nix b/pkgs/by-name/an/anubis/package.nix
index 1b5854d5388e..9601c27d7e01 100644
--- a/pkgs/by-name/an/anubis/package.nix
+++ b/pkgs/by-name/an/anubis/package.nix
@@ -43,7 +43,10 @@ buildGo124Module rec {
     homepage = "https://github.com/TecharoHQ/anubis/";
     changelog = "https://github.com/TecharoHQ/anubis/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ knightpp ];
+    maintainers = with lib.maintainers; [
+      knightpp
+      soopyc
+    ];
     mainProgram = "anubis";
   };
 }
