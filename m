From: "notohh" <github@notohh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fix editorconfig[?]
Date: Sat, 09 Dec 2023 10:06:07 +0000
Message-ID: <273106.patch.ae807a3ef655@nixpkgs.nixlore.dev>
In-Reply-To: <273106@nixpkgs.nixlore.dev>
References: <273106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273106/commits/ae807a3ef6558ae2396db2d1f071f2f584cc24e7
X-GitHub-Login: notohh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/spotify-player/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/spotify-player/default.nix b/pkgs/applications/audio/spotify-player/default.nix
index 78b04c0d433d..ff41b6da6bf8 100644
--- a/pkgs/applications/audio/spotify-player/default.nix
+++ b/pkgs/applications/audio/spotify-player/default.nix
@@ -99,4 +99,4 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dit7ya xyven1 ];
   };
-}
\ No newline at end of file
+}
