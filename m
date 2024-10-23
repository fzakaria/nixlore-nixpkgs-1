From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fakeroute: update source url
Date: Wed, 23 Oct 2024 08:00:27 +0000
Message-ID: <350662.patch.2da53e786914@nixpkgs.nixlore.dev>
In-Reply-To: <350662@nixpkgs.nixlore.dev>
References: <350662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350662/commits/2da53e786914b37e6163f14d154692fa728429a6
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maxwell.ydns.eu is no more, the repository is now at maxwell.eurofusion.eu.
---
 pkgs/tools/networking/fakeroute/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/fakeroute/default.nix b/pkgs/tools/networking/fakeroute/default.nix
index 533f21e0f5f2..797a347bb45f 100644
--- a/pkgs/tools/networking/fakeroute/default.nix
+++ b/pkgs/tools/networking/fakeroute/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
   version = "0.3";
 
   src = fetchurl {
-    url = "https://maxwell.ydns.eu/git/rnhmjoj/fakeroute/releases/download/v${version}/fakeroute-${version}.tar.gz";
+    url = "https://maxwell.eurofusion.eu/git/rnhmjoj/fakeroute/releases/download/v${version}/fakeroute-${version}.tar.gz";
     hash = "sha256-DoXGJm8vOlAD6ZuvVAt6bkgfahc8WgyYIXCrgqzfiWg=";
   };
 
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
     description = ''
       Make your machine appears to be anywhere on the internet in a traceroute
     '';
-    homepage = "https://maxwell.ydns.eu/git/rnhmjoj/fakeroute";
+    homepage = "https://maxwell.eurofusion.eu/git/rnhmjoj/fakeroute";
     license = licenses.bsd3;
     platforms = platforms.linux;
     mainProgram = "fakeroute";
