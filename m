From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] jo: add xiaoxiangmoe to maintainers
Date: Sat, 17 May 2025 17:52:07 +0000
Message-ID: <408071.patch.ee575ad6f02e@nixpkgs.nixlore.dev>
In-Reply-To: <408071@nixpkgs.nixlore.dev>
References: <408071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408071/commits/ee575ad6f02ea0d442be2bb933e26b3744281e24
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jo/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/jo/jo/package.nix b/pkgs/by-name/jo/jo/package.nix
index 19e0aa754199..a094cc64937a 100644
--- a/pkgs/by-name/jo/jo/package.nix
+++ b/pkgs/by-name/jo/jo/package.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation rec {
     mainProgram = "jo";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
+      xiaoxiangmoe
       markus1189
     ];
     platforms = lib.platforms.all;
