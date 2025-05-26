From: "Golbinex" <2061409-Golbinex@users.noreply.gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] adguardhome: Add baksa to maintainers
Date: Mon, 26 May 2025 07:08:53 +0000
Message-ID: <411034.patch.a2686ae9702f@nixpkgs.nixlore.dev>
In-Reply-To: <411034@nixpkgs.nixlore.dev>
References: <411034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411034/commits/a2686ae9702f6677bca09f81d793c68e5c5b3317
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/adguardhome/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/adguardhome/default.nix b/pkgs/servers/adguardhome/default.nix
index a3bb07fe244e..cdcddb01caba 100644
--- a/pkgs/servers/adguardhome/default.nix
+++ b/pkgs/servers/adguardhome/default.nix
@@ -49,6 +49,7 @@ buildGoModule rec {
       numkem
       iagoq
       rhoriguchi
+      baksa
     ];
     license = licenses.gpl3Only;
     mainProgram = "AdGuardHome";
