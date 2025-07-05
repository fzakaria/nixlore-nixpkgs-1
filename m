From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] scion: add ngi team
Date: Sat, 05 Jul 2025 07:14:31 +0000
Message-ID: <422630.patch.db39dd031d3c@nixpkgs.nixlore.dev>
In-Reply-To: <422630@nixpkgs.nixlore.dev>
References: <422630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422630/commits/db39dd031d3c42eee1cea418a19b8b4f7c158ef3
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scion/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sc/scion/package.nix b/pkgs/by-name/sc/scion/package.nix
index 406af5e24d4e..362ca59147a6 100644
--- a/pkgs/by-name/sc/scion/package.nix
+++ b/pkgs/by-name/sc/scion/package.nix
@@ -52,5 +52,6 @@ buildGoModule (finalAttrs: {
       sarcasticadmin
       matthewcroughan
     ];
+    teams = with lib.teams; [ ngi ];
   };
 })
