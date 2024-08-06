From: "Meow" <schutten@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Fix linting issue
Date: Tue, 06 Aug 2024 10:42:52 +0000
Message-ID: <332689.patch.857bbd5a1da2@nixpkgs.nixlore.dev>
In-Reply-To: <332689@nixpkgs.nixlore.dev>
References: <332689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332689/commits/857bbd5a1da2f7e3e8684f4cf49ef35643499833
X-GitHub-Login: GrumpyMeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/video/frigate.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 996cdf46ed49..87fdcd64db36 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -400,7 +400,7 @@ in
         8554 # RTSP feeds
         8555 # WebRTC over tcp
         8971 # Authenticated UI and API access without TLS.
-        1984 
+        1984
       ];
       allowedUDPPorts = [
         8555 # WebRTC over udp
