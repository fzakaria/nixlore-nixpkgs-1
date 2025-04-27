From: "David Wood" <david@davidtw.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] starship: remove davidtwco as maintainer
Date: Sun, 27 Apr 2025 19:26:07 +0000
Message-ID: <402347.patch.49b20a96999c@nixpkgs.nixlore.dev>
In-Reply-To: <402347@nixpkgs.nixlore.dev>
References: <402347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402347/commits/49b20a96999c79144ed51350248e8c1078bf65eb
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5be235e6c5108ec07ad6d5079ca9b2af1dc5fe39)
---
 pkgs/tools/misc/starship/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/misc/starship/default.nix b/pkgs/tools/misc/starship/default.nix
index 348529476681..094be04ce9a3 100644
--- a/pkgs/tools/misc/starship/default.nix
+++ b/pkgs/tools/misc/starship/default.nix
@@ -76,7 +76,6 @@ rustPlatform.buildRustPackage rec {
     license = licenses.isc;
     maintainers = with maintainers; [
       danth
-      davidtwco
       Br1ght0ne
       Frostman
     ];
