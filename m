From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/clash-verge: add Guanran928 as maintainer
Date: Tue, 07 May 2024 15:34:55 +0000
Message-ID: <309868.patch.023eab286d69@nixpkgs.nixlore.dev>
In-Reply-To: <309868@nixpkgs.nixlore.dev>
References: <309868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309868/commits/023eab286d691bc541089f358146bdf5117a833a
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/clash-verge.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/clash-verge.nix b/nixos/modules/programs/clash-verge.nix
index cac3130aaef9..1101174316df 100644
--- a/nixos/modules/programs/clash-verge.nix
+++ b/nixos/modules/programs/clash-verge.nix
@@ -33,5 +33,5 @@
       systemd.packages = lib.mkIf cfg.serviceMode [cfg.package];
     };
 
-  meta.maintainers = with lib.maintainers; [ zendo ];
+  meta.maintainers = with lib.maintainers; [ zendo Guanran928 ];
 }
