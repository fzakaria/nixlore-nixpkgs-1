From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] gortr: adopt package by stv0g
Date: Sun, 27 Oct 2024 09:58:51 +0000
Message-ID: <351612.patch.acefd3eb3e2c@nixpkgs.nixlore.dev>
In-Reply-To: <351612@nixpkgs.nixlore.dev>
References: <351612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351612/commits/acefd3eb3e2c45aa78ba6b8f0550d1203346f0be
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/gortr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/gortr/default.nix b/pkgs/servers/gortr/default.nix
index f947e6b9bd37..5c91a6b2ce00 100644
--- a/pkgs/servers/gortr/default.nix
+++ b/pkgs/servers/gortr/default.nix
@@ -26,6 +26,6 @@ buildGoModule rec {
     description = "RPKI-to-Router server used at Cloudflare";
     homepage = "https://github.com/cloudflare/gortr/";
     license = licenses.bsd3;
-    maintainers = [ ];
+    maintainers = with maintainers; [ stv0g ];
   };
 }
