From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] gifski: pin ffmpeg_6
Date: Fri, 12 Jul 2024 18:17:25 +0000
Message-ID: <326618.patch.58c4f3cfc89e@nixpkgs.nixlore.dev>
In-Reply-To: <326618@nixpkgs.nixlore.dev>
References: <326618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326618/commits/58c4f3cfc89e6486b5460a1b4bb30fc359a3796f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Officially supported upstream. 7.x might be a bit tricky because it
uses a fork of the ffmpeg-sys-next crate.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5df3cdaa8d49..9c19920dad9a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8207,7 +8207,7 @@ with pkgs;
   gifsicle = callPackage ../tools/graphics/gifsicle { };
 
   gifski = callPackage ../tools/graphics/gifski {
-    ffmpeg = ffmpeg_5;
+    ffmpeg = ffmpeg_6;
   };
 
   github-backup = callPackage ../tools/misc/github-backup { };
