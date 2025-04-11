From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vivaldi-ffmpeg-codecs: add sarahec as maintainer
Date: Fri, 11 Apr 2025 21:20:08 +0000
Message-ID: <398013.patch.4f5034f31296@nixpkgs.nixlore.dev>
In-Reply-To: <398013@nixpkgs.nixlore.dev>
References: <398013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398013/commits/4f5034f3129622029fa70eba43470f4554cf149c
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix b/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix
index 0872fd859b20..c5ee55008acc 100644
--- a/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix
+++ b/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation rec {
       betaboon
       cawilliamson
       fptje
+      sarahec
     ];
     platforms = [ "x86_64-linux" ];
   };
