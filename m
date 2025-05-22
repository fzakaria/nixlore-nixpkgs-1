From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] stockfish: remove unused input
Date: Thu, 22 May 2025 18:30:29 +0000
Message-ID: <409849.patch.84e39aaeaada@nixpkgs.nixlore.dev>
In-Reply-To: <409849@nixpkgs.nixlore.dev>
References: <409849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409849/commits/84e39aaeaada5b58b16fd943e0bbe07df6b1c81d
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stockfish/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/st/stockfish/package.nix b/pkgs/by-name/st/stockfish/package.nix
index 50216db2b95e..ce899bd21d90 100644
--- a/pkgs/by-name/st/stockfish/package.nix
+++ b/pkgs/by-name/st/stockfish/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchurl,
   fetchFromGitHub,
-  apple-sdk,
 }:
 
 let
