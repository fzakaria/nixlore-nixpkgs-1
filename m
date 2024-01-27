From: "Andrei Volt" <andrei@avolt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] spotify-cli: explain why check phase is disabled
Date: Sat, 27 Jan 2024 20:22:45 +0000
Message-ID: <284327.patch.6b62bc26b1e9@nixpkgs.nixlore.dev>
In-Reply-To: <284327@nixpkgs.nixlore.dev>
References: <284327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284327/commits/6b62bc26b1e9de2fb1c9bd120ce33eb9d70867bb
X-GitHub-Login: andreivolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotify-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spotify-cli/package.nix b/pkgs/by-name/sp/spotify-cli/package.nix
index 2809f9fb9a99..fc4d43ec694d 100644
--- a/pkgs/by-name/sp/spotify-cli/package.nix
+++ b/pkgs/by-name/sp/spotify-cli/package.nix
@@ -21,7 +21,7 @@ buildPythonApplication rec {
     export RELEASE_VERSION=${version}
   '';
 
-  doCheck = false;
+  doCheck = false; # no tests included
 
   meta = with lib; {
     description = "Control Spotify playback on any device through the command line.";
