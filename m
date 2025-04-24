From: "Marc Fontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Update pkgs/by-name/cs/csdreti/package.nix
Date: Thu, 24 Apr 2025 20:57:08 +0000
Message-ID: <401555.patch.2d8be9b00cdb@nixpkgs.nixlore.dev>
In-Reply-To: <401555@nixpkgs.nixlore.dev>
References: <401555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401555/commits/2d8be9b00cdbcf92c39fbb35bbdf7e236f548cff
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/by-name/cs/csdreti/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cs/csdreti/package.nix b/pkgs/by-name/cs/csdreti/package.nix
index 02a17917fd7d..784b9a9e2163 100644
--- a/pkgs/by-name/cs/csdreti/package.nix
+++ b/pkgs/by-name/cs/csdreti/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     description = "A simple DSP library and command-line tool for Software Defined Radio";
     license = licenses.gpl3Only;
     platforms = platforms.unix;
-    broken = stdenv.isDarwin;
+    broken = stdenv.hostPlatform.isDarwin;
     maintainers = teams.c3d2.members ++ [ maintainers.mafo ];
   };
 }
