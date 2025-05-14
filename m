From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ytmdesktop: use yarn-berry instead of yarn-berry_4
Date: Wed, 14 May 2025 09:47:06 +0000
Message-ID: <406985.patch.2bd28e05d2f0@nixpkgs.nixlore.dev>
In-Reply-To: <406985@nixpkgs.nixlore.dev>
References: <406985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406985/commits/2bd28e05d2f0bbed42fb50e2802513621d24a951
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/ytmdesktop/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/yt/ytmdesktop/package.nix b/pkgs/by-name/yt/ytmdesktop/package.nix
index 3540e1e631cc..05ab7c1d2ce8 100644
--- a/pkgs/by-name/yt/ytmdesktop/package.nix
+++ b/pkgs/by-name/yt/ytmdesktop/package.nix
@@ -8,16 +8,13 @@
   copyDesktopItems,
   makeWrapper,
   nodejs,
-  yarn-berry_4,
+  yarn-berry,
   zip,
 
   electron,
   commandLineArgs ? "",
 }:
 
-let
-  yarn-berry = yarn-berry_4;
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ytmdesktop";
   version = "2.0.8";
