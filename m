From: "Berry Phillips" <berryphillips@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vcluster: remove berryp from maintainers
Date: Tue, 23 Jul 2024 02:15:54 +0000
Message-ID: <329309.patch.22074851eb3c@nixpkgs.nixlore.dev>
In-Reply-To: <329309@nixpkgs.nixlore.dev>
References: <329309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329309/commits/22074851eb3ccbb26d2988626c37e766d74284a4
X-GitHub-Login: berryp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vc/vcluster/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/vc/vcluster/package.nix b/pkgs/by-name/vc/vcluster/package.nix
index bcb44ba4562d..c2308ccfe660 100644
--- a/pkgs/by-name/vc/vcluster/package.nix
+++ b/pkgs/by-name/vc/vcluster/package.nix
@@ -56,7 +56,6 @@ buildGoModule rec {
     license = lib.licenses.asl20;
     mainProgram = "vcluster";
     maintainers = with lib.maintainers; [
-      berryp
       peterromfeldhk
       qjoly
     ];
