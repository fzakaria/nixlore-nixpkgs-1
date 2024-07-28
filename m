From: "figboy9" <figboy9@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] Add figboy9 to module maintainers
Date: Sun, 28 Jul 2024 05:48:26 +0000
Message-ID: <330585.patch.67b152a087a2@nixpkgs.nixlore.dev>
In-Reply-To: <330585@nixpkgs.nixlore.dev>
References: <330585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330585/commits/67b152a087a28cfab0191229af4626b432a6762a
X-GitHub-Login: figboy9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/veilid.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/veilid.nix b/nixos/modules/services/networking/veilid.nix
index 098b74b683e3..5ff7b3b196fc 100644
--- a/nixos/modules/services/networking/veilid.nix
+++ b/nixos/modules/services/networking/veilid.nix
@@ -603,4 +603,5 @@ in {
     };
   };
 
+  meta.maintainers = with lib.maintainers; [ figboy9 ];
 }
