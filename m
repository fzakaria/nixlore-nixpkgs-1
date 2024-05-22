From: "Assistant" <assistant.moetron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] twitch-chat-downloader: add assistant to maintainers
Date: Wed, 22 May 2024 03:36:10 +0000
Message-ID: <313560.patch.bd1dafa8d6b7@nixpkgs.nixlore.dev>
In-Reply-To: <313560@nixpkgs.nixlore.dev>
References: <313560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313560/commits/bd1dafa8d6b7dd2ab3adb95bc5eb03b555aa8630
X-GitHub-Login: Assistant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
