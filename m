From: "Flo" <max06.net@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] vivaldi: add max06 as maintainer
Date: Thu, 05 Jun 2025 23:14:20 +0000
Message-ID: <414371.patch.d5274c657065@nixpkgs.nixlore.dev>
In-Reply-To: <414371@nixpkgs.nixlore.dev>
References: <414371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414371/commits/d5274c657065ca1aa605cda1aa24f76cad64859e
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2dedc5349140ad843e7d0f6cf64b08db043c2eb4)
---
 pkgs/by-name/vi/vivaldi/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index 921b5363defc..b03a862c7713 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -235,6 +235,7 @@ stdenv.mkDerivation rec {
     mainProgram = "vivaldi";
     maintainers = with lib.maintainers; [
       marcusramberg
+      max06
       rewine
     ];
     platforms = [
