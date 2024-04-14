From: "deviantsemicolon" <masteryehuda816@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] updated spotify-qt hash
Date: Sun, 14 Apr 2024 23:49:50 +0000
Message-ID: <304127.patch.28e38b1156a1@nixpkgs.nixlore.dev>
In-Reply-To: <304127@nixpkgs.nixlore.dev>
References: <304127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304127/commits/28e38b1156a1ccc72107015fc84cc415c8705158
X-GitHub-Login: deviantsemicolon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/spotify-qt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/spotify-qt/default.nix b/pkgs/applications/audio/spotify-qt/default.nix
index ad443501d562..380642d94712 100644
--- a/pkgs/applications/audio/spotify-qt/default.nix
+++ b/pkgs/applications/audio/spotify-qt/default.nix
@@ -15,7 +15,7 @@ mkDerivation rec {
       owner = "kraxarn";
       repo = pname;
       rev = "v${version}";
-      sha256 = "sha256-8rLpasgXiaL2KpGnYMQdNN2ayjcSkmz5hDkNBnKNWHk=";
+      sha256 = "sha256-coPYYLKC4E8snHx/GgV3Oy79Y9yvs/TeUBDoQZxO9Gs=";
    };
 
    buildInputs = [ libxcb qtbase qtsvg ];
