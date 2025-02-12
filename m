From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/66] nixos/wg-access-server: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:21:12 +0000
Message-ID: <381524.patch.feb0f548081a@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/feb0f548081a469edb6db9952b15746df098b75a
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/wg-access-server.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/wg-access-server.nix b/nixos/modules/services/networking/wg-access-server.nix
index a0777fd86e30..d27f891d3d2e 100644
--- a/nixos/modules/services/networking/wg-access-server.nix
+++ b/nixos/modules/services/networking/wg-access-server.nix
@@ -43,7 +43,7 @@ in
           };
         };
       };
-      description = "See https://www.freie-netze.org/wg-access-server/2-configuration/ for possible options";
+      description = "See <https://www.freie-netze.org/wg-access-server/2-configuration/> for possible options";
     };
 
     secretsFile = mkOption {
