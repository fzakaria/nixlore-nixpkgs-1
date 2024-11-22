From: "Chris Montgomery" <chmont@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] beets: mark builtin acousticbrainz plugin as deprecated
Date: Fri, 22 Nov 2024 07:37:37 +0000
Message-ID: <358086.patch.538aacc16118@nixpkgs.nixlore.dev>
In-Reply-To: <358086@nixpkgs.nixlore.dev>
References: <358086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358086/commits/538aacc1611841a8ab1c588fff24c2c01b707036
X-GitHub-Login: montchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happened in v2.0.0.
---
 pkgs/tools/audio/beets/builtin-plugins.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/audio/beets/builtin-plugins.nix b/pkgs/tools/audio/beets/builtin-plugins.nix
index 2b9ee3bc5d03..88194bc663e8 100644
--- a/pkgs/tools/audio/beets/builtin-plugins.nix
+++ b/pkgs/tools/audio/beets/builtin-plugins.nix
@@ -12,8 +12,6 @@
     deprecated = true;
     testPaths = [ ];
   };
-
-  acousticbrainz.propagatedBuildInputs = [ python3Packages.requests ];
   albumtypes = { };
   aura = {
     propagatedBuildInputs = with python3Packages; [ flask pillow ];
