From: "Andrei Volt" <andrei@avolt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] spotify-cli: remove extraneous punctuation
Date: Sat, 27 Jan 2024 20:22:46 +0000
Message-ID: <284327.patch.51fe7f88f75d@nixpkgs.nixlore.dev>
In-Reply-To: <284327@nixpkgs.nixlore.dev>
References: <284327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284327/commits/51fe7f88f75dcfcca4b788b78c3c9b19f9c7bf0c
X-GitHub-Login: andreivolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotify-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spotify-cli/package.nix b/pkgs/by-name/sp/spotify-cli/package.nix
index fc4d43ec694d..13a1a572818e 100644
--- a/pkgs/by-name/sp/spotify-cli/package.nix
+++ b/pkgs/by-name/sp/spotify-cli/package.nix
@@ -24,7 +24,7 @@ buildPythonApplication rec {
   doCheck = false; # no tests included
 
   meta = with lib; {
-    description = "Control Spotify playback on any device through the command line.";
+    description = "Control Spotify playback on any device through the command line";
     homepage = "https://github.com/ledesmablt/spotify-cli";
     mainProgram = "spotify-cli";
     license = licenses.mit;
