From: "Flo" <max06.net@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vivaldi: add max06 as maintainer
Date: Sun, 01 Jun 2025 20:02:25 +0000
Message-ID: <413019.patch.2dedc5349140@nixpkgs.nixlore.dev>
In-Reply-To: <413019@nixpkgs.nixlore.dev>
References: <413019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413019/commits/2dedc5349140ad843e7d0f6cf64b08db043c2eb4
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
