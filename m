From: "Thomas BESSOU" <thomas.bessou@hotmail.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] streamlink-twitch-gui-bin: add meta.mainProgram
Date: Sun, 21 Jan 2024 19:48:00 +0000
Message-ID: <282676.patch.073e73657dfb@nixpkgs.nixlore.dev>
In-Reply-To: <282676@nixpkgs.nixlore.dev>
References: <282676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282676/commits/073e73657dfb47095b9835e33df303a655bc040b
X-GitHub-Login: Ten0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that `nix run` works
---
 pkgs/applications/video/streamlink-twitch-gui/bin.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/streamlink-twitch-gui/bin.nix b/pkgs/applications/video/streamlink-twitch-gui/bin.nix
index 89a441159de0..ac74ed748f41 100644
--- a/pkgs/applications/video/streamlink-twitch-gui/bin.nix
+++ b/pkgs/applications/video/streamlink-twitch-gui/bin.nix
@@ -121,6 +121,7 @@ stdenv.mkDerivation rec {
     downloadPage = "https://github.com/streamlink/streamlink-twitch-gui/releases";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.mit;
+    mainProgram = "streamlink-twitch-gui";
     maintainers = with maintainers; [ rileyinman ];
     platforms = [ "x86_64-linux" "i686-linux" ];
   };
