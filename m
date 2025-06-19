From: "Leon Schuermann" <leon@is.currently.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/stunnel: give up maintainerhsip
Date: Thu, 19 Jun 2025 18:57:37 +0000
Message-ID: <418234.patch.5fe0a4bef694@nixpkgs.nixlore.dev>
In-Reply-To: <418234@nixpkgs.nixlore.dev>
References: <418234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418234/commits/5fe0a4bef6942340880506dd5d9fd6c8fb1444a4
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/stunnel.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/stunnel.nix b/nixos/modules/services/networking/stunnel.nix
index c986fc604a64..9ff040191361 100644
--- a/nixos/modules/services/networking/stunnel.nix
+++ b/nixos/modules/services/networking/stunnel.nix
@@ -225,8 +225,7 @@ in
   };
 
   meta.maintainers = with lib.maintainers; [
-    # Server side
-    lschuermann
+    # Server side: maintainers wanted
     # Client side
     das_j
   ];
