From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/66] nixos/invidious: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:21:24 +0000
Message-ID: <381524.patch.0818afbcc1ae@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/0818afbcc1ae34a8e0f7ce9431b8cbaa47d6eaa3
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/invidious.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/invidious.nix b/nixos/modules/services/web-apps/invidious.nix
index 1429a131e5d1..64bd8751bb3d 100644
--- a/nixos/modules/services/web-apps/invidious.nix
+++ b/nixos/modules/services/web-apps/invidious.nix
@@ -343,7 +343,7 @@ in
       description = ''
         How many invidious instances to run.
 
-        See https://docs.invidious.io/improve-public-instance/#2-multiple-invidious-processes for more details
+        See <https://docs.invidious.io/improve-public-instance/#2-multiple-invidious-processes> for more details
         on how this is intended to work. All instances beyond the first one have the options `channel_threads`
         and `feed_threads` set to 0 to avoid conflicts with multiple instances refreshing subscriptions. Instances
         will be configured to bind to consecutive ports starting with {option}`services.invidious.port` for the
@@ -449,7 +449,7 @@ in
 
           If {option}`services.invidious.nginx.enable` is used, nginx will be configured automatically. If not, you
           need to configure a reverse proxy yourself according to
-          https://docs.invidious.io/improve-public-instance/#3-speed-up-video-playback-with-http3-ytproxy.
+          <https://docs.invidious.io/improve-public-instance/#3-speed-up-video-playback-with-http3-ytproxy>.
         '';
       };
 
