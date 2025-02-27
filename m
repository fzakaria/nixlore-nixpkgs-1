From: "Dan Lock" <codenil@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teamspeak6-client: rename the desktop entry
Date: Thu, 27 Feb 2025 16:23:48 +0000
Message-ID: <385586.patch.1d76886bcbf9@nixpkgs.nixlore.dev>
In-Reply-To: <385586@nixpkgs.nixlore.dev>
References: <385586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385586/commits/1d76886bcbf92511bdaf6fe7fab4940bfdc082d8
X-GitHub-Login: CodedNil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/teamspeak6-client/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/teamspeak6-client/package.nix b/pkgs/by-name/te/teamspeak6-client/package.nix
index feef9378133c..a05263c1353d 100644
--- a/pkgs/by-name/te/teamspeak6-client/package.nix
+++ b/pkgs/by-name/te/teamspeak6-client/package.nix
@@ -74,7 +74,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       name = "TeamSpeak";
       exec = "TeamSpeak";
       icon = "teamspeak6-client";
-      desktopName = "teamspeak6-client";
+      desktopName = "TeamSpeak";
       comment = "TeamSpeak Voice Communication Client";
       categories = [
         "Audio"
