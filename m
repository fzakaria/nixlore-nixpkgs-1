From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers/teams: remove myself from tts team
Date: Fri, 17 Nov 2023 01:48:12 +0000
Message-ID: <268000.patch.8c3e1b08901a@nixpkgs.nixlore.dev>
In-Reply-To: <268000@nixpkgs.nixlore.dev>
References: <268000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268000/commits/8c3e1b08901a1ec4f5eceab4c030fc494278884c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not been using tts in a long time and I lack the motivation to
continue updating it.
---
 maintainers/team-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 3ad43f2a34e4..6fd035de0582 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -916,7 +916,6 @@ with lib.maintainers; {
 
   tts = {
     members = [
-      hexa
       mic92
     ];
     scope = "coqui-ai TTS (formerly Mozilla TTS) and leaf packages";
