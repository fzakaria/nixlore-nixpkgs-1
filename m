From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] nixos/searx: match maintainers with searxng package
Date: Sun, 06 Oct 2024 02:01:18 +0000
Message-ID: <346777.patch.d88324eff3a8@nixpkgs.nixlore.dev>
In-Reply-To: <346777@nixpkgs.nixlore.dev>
References: <346777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346777/commits/d88324eff3a8c46df3d30e4a11e18fa7f8ae8a84
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/searx.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
index 0b5ee7259d3b..cc3f11f719e0 100644
--- a/nixos/modules/services/networking/searx.nix
+++ b/nixos/modules/services/networking/searx.nix
@@ -318,7 +318,7 @@ in
   };
 
   meta.maintainers = with maintainers; [
-    rnhmjoj
+    SuperSandro2000
     _999eagle
   ];
 }
