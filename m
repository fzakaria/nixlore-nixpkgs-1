From: "binarious" <git@binarious.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] Update pkgs/applications/audio/youtube-music/default.nix
Date: Thu, 18 Apr 2024 10:40:05 +0000
Message-ID: <305026.patch.cd4bc3fb3cd3@nixpkgs.nixlore.dev>
In-Reply-To: <305026@nixpkgs.nixlore.dev>
References: <305026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305026/commits/cd4bc3fb3cd3a6479da9ee5f70ed4f55b1a80d4e
X-GitHub-Login: binarious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Marco Rebhan <me@dblsaiko.net>
---
 pkgs/applications/audio/youtube-music/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/youtube-music/default.nix b/pkgs/applications/audio/youtube-music/default.nix
index 17f7e76b8981..3fb53fc78e58 100644
--- a/pkgs/applications/audio/youtube-music/default.nix
+++ b/pkgs/applications/audio/youtube-music/default.nix
@@ -50,8 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
     outputHash = {
       x86_64-linux = "sha256-eY4n8XN+ItCqECUe/L96qQ412fiwekGqTuLW4GphBnw=";
       aarch64-linux = "sha256-MZzuqGhmxbDOCMzBP9jHOPrHk6ENusvyX7iDyaq+lD4=";
-      x86_64-darwin = lib.fakeHash;
-      aarch64-darwin = lib.fakeHash;
+      x86_64-darwin = "sha256-3O/YDZNQ7mTvDF6hRKPekQifOjUBLc4pYYn1WJdtPP4=";
+      aarch64-darwin = "sha256-NwTIUxTmB637Ibr6Zuwu3ah3fFtZqfc9usf0I+CAORU=";
     }.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
   };
 
