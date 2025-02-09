From: =?utf-8?q?=E7=BA=B3=E8=A5=BF=E5=A6=B2_=C2=B7_Nahida?= <me@nahida.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] doc: add `zashboard` for `services.mihomo.webui.description`
Date: Sun, 09 Feb 2025 15:15:01 +0000
Message-ID: <380654.patch.043af40c861b@nixpkgs.nixlore.dev>
In-Reply-To: <380654@nixpkgs.nixlore.dev>
References: <380654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380654/commits/043af40c861b499066ee93642ec5c78877d2e8bf
X-GitHub-Login: Buer-Nahida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/mihomo.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/mihomo.nix b/nixos/modules/services/networking/mihomo.nix
index 05d3d304d460..51a3111bafa2 100644
--- a/nixos/modules/services/networking/mihomo.nix
+++ b/nixos/modules/services/networking/mihomo.nix
@@ -38,6 +38,8 @@ in
           - https://yacd.haishan.me
         - clash-dashboard:
           - https://clash.razord.top
+        - zashboard:
+          - https://board.zash.run.place/
       '';
     };
 
