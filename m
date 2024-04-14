From: "deviantsemicolon" <masteryehuda816@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] updated spotify-qt version
Date: Sun, 14 Apr 2024 23:49:49 +0000
Message-ID: <304127.patch.6ba3b753af78@nixpkgs.nixlore.dev>
In-Reply-To: <304127@nixpkgs.nixlore.dev>
References: <304127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304127/commits/6ba3b753af7818b1b20fc2b03d9d56d6f8497f45
X-GitHub-Login: deviantsemicolon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/spotify-qt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/spotify-qt/default.nix b/pkgs/applications/audio/spotify-qt/default.nix
index 4f6460bd3a2d..ad443501d562 100644
--- a/pkgs/applications/audio/spotify-qt/default.nix
+++ b/pkgs/applications/audio/spotify-qt/default.nix
@@ -9,7 +9,7 @@
 
 mkDerivation rec {
    pname = "spotify-qt";
-   version = "3.9";
+   version = "3.11";
 
    src = fetchFromGitHub {
       owner = "kraxarn";
