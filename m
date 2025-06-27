From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adguardhome: set channel
Date: Fri, 27 Jun 2025 22:12:57 +0000
Message-ID: <420648.patch.9690ee771017@nixpkgs.nixlore.dev>
In-Reply-To: <420648@nixpkgs.nixlore.dev>
References: <420648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420648/commits/9690ee77101777ac45be274fa7fbc99374adfc4c
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adguardhome/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ad/adguardhome/package.nix b/pkgs/by-name/ad/adguardhome/package.nix
index 3b2db9ab6b80..a9263c9d530d 100644
--- a/pkgs/by-name/ad/adguardhome/package.nix
+++ b/pkgs/by-name/ad/adguardhome/package.nix
@@ -41,6 +41,7 @@ buildGoModule (finalAttrs: {
     "-s"
     "-w"
     "-X github.com/AdguardTeam/AdGuardHome/internal/version.version=${finalAttrs.version}"
+    "-X github.com/AdguardTeam/AdGuardHome/internal/version.channel=release"
   ];
 
   passthru = {
