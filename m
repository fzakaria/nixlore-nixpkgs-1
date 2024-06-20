From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/firefox: add linsui as maintainer
Date: Thu, 20 Jun 2024 13:33:34 +0000
Message-ID: <321254.patch.4360c170f39a@nixpkgs.nixlore.dev>
In-Reply-To: <321254@nixpkgs.nixlore.dev>
References: <321254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321254/commits/4360c170f39a0db9d5819c48a7cc08966b95dae0
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/firefox.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
index 055f318ac35d..fe3ebf01bf2a 100644
--- a/nixos/modules/programs/firefox.nix
+++ b/nixos/modules/programs/firefox.nix
@@ -316,5 +316,5 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ danth ];
+  meta.maintainers = with lib.maintainers; [ danth linsui ];
 }
