From: "tksldk" <sania.shaikh@ny.email.gs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] espeak: update hash attribute
Date: Tue, 26 Mar 2024 12:57:31 +0000
Message-ID: <299180.patch.ce71a57ddbea@nixpkgs.nixlore.dev>
In-Reply-To: <299180@nixpkgs.nixlore.dev>
References: <299180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299180/commits/ce71a57ddbeaa91ca3333b401106f0f1a52b1bd6
X-GitHub-Login: tksldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

espeak: update hash attribute
---
 pkgs/applications/audio/espeak-ng/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/espeak-ng/default.nix b/pkgs/applications/audio/espeak-ng/default.nix
index f644481b6c4a..8b6ef153b3bf 100644
--- a/pkgs/applications/audio/espeak-ng/default.nix
+++ b/pkgs/applications/audio/espeak-ng/default.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     })
     (fetchpatch {
       url = "https://github.com/espeak-ng/espeak-ng/commit/b7ebfedadced920daa8abf44bf8e6ff8797fa705.patch";
-      hash = "0djnij1v7nidhflqa9rlgzka88swk69zyywqbkmk6hczhd1y0yk2";
+      sha256 = "0djnij1v7nidhflqa9rlgzka88swk69zyywqbkmk6hczhd1y0yk2";
     })
   ] ++ lib.optionals mbrolaSupport [
     # Hardcode correct mbrola paths.
