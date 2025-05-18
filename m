From: "Evan Scamehorn" <63885438+evan203@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update URL to docs
Date: Sun, 18 May 2025 21:23:58 +0000
Message-ID: <408504.patch.bd7fda12537b@nixpkgs.nixlore.dev>
In-Reply-To: <408504@nixpkgs.nixlore.dev>
References: <408504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408504/commits/bd7fda12537b5576d8e80d718688aa5c8e7847b6
X-GitHub-Login: evan203
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/spotifyd.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
index 1f6ab0b5f75b..2264d7c39c6b 100644
--- a/nixos/modules/services/audio/spotifyd.nix
+++ b/nixos/modules/services/audio/spotifyd.nix
@@ -28,7 +28,7 @@ in
         type = lib.types.lines;
         description = ''
           (Deprecated) Configuration for Spotifyd. For syntax and directives, see
-          <https://docs.spotifyd.rs/config/File.html>.
+          <https://docs.spotifyd.rs/configuration/index.html#config-file>.
         '';
       };
 
@@ -40,7 +40,7 @@ in
         };
         description = ''
           Configuration for Spotifyd. For syntax and directives, see
-          <https://docs.spotifyd.rs/config/File.html>.
+          <https://docs.spotifyd.rs/configuration/index.html#config-file>.
         '';
       };
     };
