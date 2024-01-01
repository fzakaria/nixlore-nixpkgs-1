From: "Anthony Carrico" <acarrico@memebeam.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Uses nixpkgs conventions for version in acdbe
Date: Mon, 01 Jan 2024 21:38:04 +0000
Message-ID: <278150.patch.738102e96204@nixpkgs.nixlore.dev>
In-Reply-To: <278150@nixpkgs.nixlore.dev>
References: <278150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278150/commits/738102e96204e62cd09ec45c8a7c93778055b8d3
X-GitHub-Login: acarrico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 pkgs/applications/audio/abcde/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/abcde/default.nix b/pkgs/applications/audio/abcde/default.nix
index dc332d7d2fa1..24cc4671ad63 100644
--- a/pkgs/applications/audio/abcde/default.nix
+++ b/pkgs/applications/audio/abcde/default.nix
@@ -4,7 +4,7 @@
 , fetchFromGitHub
 , makeWrapper }:
 
-let version = "2.9.4pr4";
+let version = "2.9.3-unstable-2023-04-23";
 in
   stdenv.mkDerivation {
     pname = "abcde";
