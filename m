From: "deviantsemicolon" <masteryehuda816@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] spotify-qt: 3.9 -> 3.11
Date: Sun, 14 Apr 2024 23:49:51 +0000
Message-ID: <304127.patch.3cbd4a0de02c@nixpkgs.nixlore.dev>
In-Reply-To: <304127@nixpkgs.nixlore.dev>
References: <304127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304127/commits/3cbd4a0de02cca1ed3cced7f36f433f082e717dc
X-GitHub-Login: deviantsemicolon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/spotify-qt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/spotify-qt/default.nix b/pkgs/applications/audio/spotify-qt/default.nix
index 380642d94712..d5947d145172 100644
--- a/pkgs/applications/audio/spotify-qt/default.nix
+++ b/pkgs/applications/audio/spotify-qt/default.nix
@@ -15,7 +15,7 @@ mkDerivation rec {
       owner = "kraxarn";
       repo = pname;
       rev = "v${version}";
-      sha256 = "sha256-coPYYLKC4E8snHx/GgV3Oy79Y9yvs/TeUBDoQZxO9Gs=";
+      sha256 = "sha256-Dm+ELHtYZGSzJSrERtvpuuV5cVZ9ah9WQ0iTTJqGqVg=";
    };
 
    buildInputs = [ libxcb qtbase qtsvg ];
