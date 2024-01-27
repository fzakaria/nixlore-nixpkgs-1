From: "Andrei Volt" <andrei@avolt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] spotify-cli: add mainProgram
Date: Sat, 27 Jan 2024 20:22:44 +0000
Message-ID: <284327.patch.8a93047d0522@nixpkgs.nixlore.dev>
In-Reply-To: <284327@nixpkgs.nixlore.dev>
References: <284327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284327/commits/8a93047d0522b1d52caee9f199812a65eddd232f
X-GitHub-Login: andreivolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotify-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sp/spotify-cli/package.nix b/pkgs/by-name/sp/spotify-cli/package.nix
index 12848dcbb6ef..2809f9fb9a99 100644
--- a/pkgs/by-name/sp/spotify-cli/package.nix
+++ b/pkgs/by-name/sp/spotify-cli/package.nix
@@ -26,6 +26,7 @@ buildPythonApplication rec {
   meta = with lib; {
     description = "Control Spotify playback on any device through the command line.";
     homepage = "https://github.com/ledesmablt/spotify-cli";
+    mainProgram = "spotify-cli";
     license = licenses.mit;
     maintainers = with maintainers; [ andreivolt ];
   };
