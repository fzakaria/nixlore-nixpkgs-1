From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rewind-ai: 1.5284-15284.1-dcd0176-20240504 -> 1.5310-15310.1-5f6bcc5-20240930
Date: Fri, 04 Oct 2024 12:57:31 +0000
Message-ID: <346426.patch.b3b6abf1e04b@nixpkgs.nixlore.dev>
In-Reply-To: <346426@nixpkgs.nixlore.dev>
References: <346426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346426/commits/b3b6abf1e04b0a84a8286091f48e446c620fabbe
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rewind-ai/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/rewind-ai/package.nix b/pkgs/by-name/re/rewind-ai/package.nix
index cfd1db484671..d1ca6ddf5389 100644
--- a/pkgs/by-name/re/rewind-ai/package.nix
+++ b/pkgs/by-name/re/rewind-ai/package.nix
@@ -16,7 +16,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   # 15284.1 (build number)
   # dcd0176 (commit hash)
   # 20240504 (pub date)
-  version = "1.5284-15284.1-dcd0176-20240504";
+  version = "1.5310-15310.1-5f6bcc5-20240930";
 
   src = fetchzip {
     url =
@@ -25,7 +25,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         commitHash = lib.elemAt (lib.splitString "-" finalAttrs.version) 2;
       in
       "https://updates.rewind.ai/builds/main/b${buildNumber}-main-${commitHash}.zip";
-    hash = "sha256-Y7iAYHH/msZoXFzAZHJb6YoDz5fwMPHJx1kg7TqP5Gw=";
+    hash = "sha256-uNqblEOezCj1JanDl6MZZO3GLX5jgWh19VeMcmwZvZg=";
   };
 
   installPhase = ''
