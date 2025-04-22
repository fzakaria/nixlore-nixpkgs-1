From: "TutchMe" <hoooper10@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] spotify: correct package path in update script
Date: Tue, 22 Apr 2025 21:19:05 +0000
Message-ID: <400943.patch.4e22a2eea537@nixpkgs.nixlore.dev>
In-Reply-To: <400943@nixpkgs.nixlore.dev>
References: <400943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400943/commits/4e22a2eea5374245a86f237f86bf49594b027e03
X-GitHub-Login: TutchMe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotify/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spotify/update.sh b/pkgs/by-name/sp/spotify/update.sh
index 9bd983755c71..d7f40c782902 100755
--- a/pkgs/by-name/sp/spotify/update.sh
+++ b/pkgs/by-name/sp/spotify/update.sh
@@ -20,7 +20,7 @@
 
 channel="${1:-stable}" # stable/candidate/edge
 nixpkgs="$(git rev-parse --show-toplevel)"
-spotify_nix="$nixpkgs/pkgs/applications/audio/spotify/linux.nix"
+spotify_nix="$nixpkgs/pkgs/by-name/sp/spotify/linux.nix"
 
 
 #
