From: "Evan Scamehorn" <63885438+evan203@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/spotifyd: Fix 404 URLs (#408504)
Date: Wed, 21 May 2025 06:46:59 +0000
Message-ID: <409304.patch.e9461aa3e34c@nixpkgs.nixlore.dev>
In-Reply-To: <409304@nixpkgs.nixlore.dev>
References: <409304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409304/commits/e9461aa3e34cf8e6ae3221bc8f12b47dafbb9bfa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a4e1ad552172ff52df70620094d69bc14c1ad984)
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
