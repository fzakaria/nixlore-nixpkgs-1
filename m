From: "Assistant" <assistant.moetron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] twitch-chat-downloader: add assistant to maintainers
Date: Wed, 19 Jun 2024 00:40:31 +0000
Message-ID: <320906.patch.2c8ac4c49c7e@nixpkgs.nixlore.dev>
In-Reply-To: <320906@nixpkgs.nixlore.dev>
References: <320906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320906/commits/2c8ac4c49c7ea150465915045211cebdff8af3f9
X-GitHub-Login: Assistant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bd1dafa8d6b7dd2ab3adb95bc5eb03b555aa8630)
---
 pkgs/applications/misc/twitch-chat-downloader/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/twitch-chat-downloader/default.nix b/pkgs/applications/misc/twitch-chat-downloader/default.nix
index 459a47bfcab0..c649aa3811c5 100644
--- a/pkgs/applications/misc/twitch-chat-downloader/default.nix
+++ b/pkgs/applications/misc/twitch-chat-downloader/default.nix
@@ -34,6 +34,6 @@ buildPythonApplication rec {
     mainProgram = "tcd";
     homepage = "https://github.com/TheDrHax/Twitch-Chat-Downloader";
     license = licenses.mit;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ assistant ];
   };
 }
