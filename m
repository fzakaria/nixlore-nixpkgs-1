From: "Oleksii Filonenko" <12615679+Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hnterm: run nixfmt-rfc-style
Date: Wed, 02 Oct 2024 17:04:43 +0000
Message-ID: <345976.patch.59c2df6d2b83@nixpkgs.nixlore.dev>
In-Reply-To: <345976@nixpkgs.nixlore.dev>
References: <345976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345976/commits/59c2df6d2b8317776da99a276fbabdd935fd63bc
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hn/hnterm/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/hn/hnterm/package.nix b/pkgs/by-name/hn/hnterm/package.nix
index 9bce0bb1e966..61610cc74874 100644
--- a/pkgs/by-name/hn/hnterm/package.nix
+++ b/pkgs/by-name/hn/hnterm/package.nix
@@ -25,9 +25,7 @@ stdenv.mkDerivation {
   buildInputs = [
     curl
     ncurses
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin (with darwin.apple_sdk.frameworks; [
-    Cocoa
-  ]);
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin (with darwin.apple_sdk.frameworks; [ Cocoa ]);
 
   meta = {
     description = "Browse Hacker News interactively in your terminal";
