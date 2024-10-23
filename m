From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] magnetico: update source url
Date: Wed, 23 Oct 2024 08:00:26 +0000
Message-ID: <350662.patch.4dffcfc39593@nixpkgs.nixlore.dev>
In-Reply-To: <350662@nixpkgs.nixlore.dev>
References: <350662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350662/commits/4dffcfc39593f16a9f830e195b26d6d41b036502
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maxwell.ydns.eu is no more, the repository is now at maxwell.eurofusion.eu.
---
 pkgs/applications/networking/p2p/magnetico/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/p2p/magnetico/default.nix b/pkgs/applications/networking/p2p/magnetico/default.nix
index aeb6ec21fb26..fb363bc802f4 100644
--- a/pkgs/applications/networking/p2p/magnetico/default.nix
+++ b/pkgs/applications/networking/p2p/magnetico/default.nix
@@ -11,7 +11,7 @@ buildGoModule rec {
   version = "0.12.1";
 
   src = fetchFromGitea {
-    domain = "maxwell.ydns.eu/git";
+    domain = "maxwell.eurofusion.eu/git";
     owner  = "rnhmjoj";
     repo   = "magnetico";
     rev    = "v${version}";
@@ -31,7 +31,7 @@ buildGoModule rec {
 
   meta = with lib; {
     description  = "Autonomous (self-hosted) BitTorrent DHT search engine suite";
-    homepage     = "https://maxwell.ydns.eu/git/rnhmjoj/magnetico";
+    homepage     = "https://maxwell.eurofusion.eu/git/rnhmjoj/magnetico";
     license      = licenses.agpl3Only;
     badPlatforms = platforms.darwin;
     maintainers  = with maintainers; [ rnhmjoj ];
