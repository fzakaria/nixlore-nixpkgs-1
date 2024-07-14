From: "summersamara" <126388106+summersamara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] remove empty line
Date: Sun, 14 Jul 2024 18:27:46 +0000
Message-ID: <327172.patch.f6f1f031038f@nixpkgs.nixlore.dev>
In-Reply-To: <327172@nixpkgs.nixlore.dev>
References: <327172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327172/commits/f6f1f031038f646fc0ac4b3059621913ca102151
X-GitHub-Login: summersamara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/vi/visual-hexdiff/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/vi/visual-hexdiff/package.nix b/pkgs/by-name/vi/visual-hexdiff/package.nix
index d2efa177a6ab..bcc3d2bfb660 100644
--- a/pkgs/by-name/vi/visual-hexdiff/package.nix
+++ b/pkgs/by-name/vi/visual-hexdiff/package.nix
@@ -46,5 +46,4 @@ stdenv.mkDerivation {
     mainProgram = "hexdiff";
     platforms = platforms.all;
   };
-
 }
