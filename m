From: "Jean Lucas" <jean@4ray.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] headphones-toolbox: add flacks as maintainer
Date: Wed, 26 Mar 2025 14:52:18 +0000
Message-ID: <393404.patch.f88aeb9c35a2@nixpkgs.nixlore.dev>
In-Reply-To: <393404@nixpkgs.nixlore.dev>
References: <393404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393404/commits/f88aeb9c35a207d8b52d773855b107bcce5752b6
X-GitHub-Login: flacks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/headphones-toolbox/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/he/headphones-toolbox/package.nix b/pkgs/by-name/he/headphones-toolbox/package.nix
index 550fe4e55f42..3b4c5f783729 100644
--- a/pkgs/by-name/he/headphones-toolbox/package.nix
+++ b/pkgs/by-name/he/headphones-toolbox/package.nix
@@ -42,6 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with maintainers; [
       knarkzel
       nyabinary
+      flacks
     ];
     license = licenses.gpl3Only;
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
