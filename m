From: "Meow" <schutten@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Fix lint issues
Date: Tue, 06 Aug 2024 10:42:49 +0000
Message-ID: <332689.patch.a1fc0873c1f6@nixpkgs.nixlore.dev>
In-Reply-To: <332689@nixpkgs.nixlore.dev>
References: <332689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332689/commits/a1fc0873c1f60b3aa4cec1ab582da7d28b29fb33
X-GitHub-Login: GrumpyMeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/video/frigate.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index c449032dca38..d9f3794702a3 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -137,7 +137,7 @@ in
         secure-token
         rtmp
         vod
-      ];      
+      ];
       upstreams = {
         frigate-api.servers = {
           "127.0.0.1:5001" = { };
@@ -395,8 +395,8 @@ in
     networking.firewall = mkIf cfg.openFirewall {
       allowedTCPPorts = [
         5000 # Internal unauthenticated UI and API access.
-        5001 
-        5002 
+        5001
+        5002
         8002
         8554 # RTSP feeds
         8555 # WebRTC over tcp
