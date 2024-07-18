From: "Yurii Matsiuk" <24990891+ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/development/libraries/libfprint-2-tod1-vfs0090/default.nix
Date: Thu, 18 Jul 2024 10:23:57 +0000
Message-ID: <328139.patch.e8c592767784@nixpkgs.nixlore.dev>
In-Reply-To: <328139@nixpkgs.nixlore.dev>
References: <328139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328139/commits/e8c592767784198cc49c55701095df82879b9dd1
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/libraries/libfprint-2-tod1-vfs0090/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libfprint-2-tod1-vfs0090/default.nix b/pkgs/development/libraries/libfprint-2-tod1-vfs0090/default.nix
index 4c6c89cdf078..8d8233efbe53 100644
--- a/pkgs/development/libraries/libfprint-2-tod1-vfs0090/default.nix
+++ b/pkgs/development/libraries/libfprint-2-tod1-vfs0090/default.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation rec{
     domain = "gitlab.freedesktop.org";
     owner = "3v1n0";
     repo = "libfprint-tod-vfs0090";
-    rev = "${version}";
+    rev = version;
     sha256 = "sha256-Qy2GYyx5aG1HfeAMVsiI3wLbfaN0bfjAOG0Jd9OnCdU=";
   };
 
