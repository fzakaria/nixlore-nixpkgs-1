From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immich: comment reasoning for jellyfin-ffmpeg
Date: Sun, 03 Nov 2024 13:45:18 +0000
Message-ID: <353381.patch.834c2ad5c201@nixpkgs.nixlore.dev>
In-Reply-To: <353381@nixpkgs.nixlore.dev>
References: <353381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353381/commits/834c2ad5c201a54d70c40210ac22073b86b90f99
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the jellyfin-ffmpeg variant has a reason (TL;DR: used by upstream), which is now mentioned & linked to in the nix file itself, see https://github.com/NixOS/nixpkgs/issues/351943.
Extends https://github.com/NixOS/nixpkgs/pull/351975.
---
 pkgs/by-name/im/immich/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index 66213718fd23..a018bee46c88 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -17,7 +17,7 @@
   cacert,
   unzip,
   # runtime deps
-  jellyfin-ffmpeg,
+  jellyfin-ffmpeg, # Immich depends on the jellyfin customizations, see https://github.com/NixOS/nixpkgs/issues/351943
   imagemagick,
   libraw,
   libheif,
