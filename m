From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/28] qt-faststart only in full
Date: Fri, 17 May 2024 12:01:34 +0000
Message-ID: <312432.patch.456029010fb4@nixpkgs.nixlore.dev>
In-Reply-To: <312432@nixpkgs.nixlore.dev>
References: <312432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312432/commits/456029010fb4a6e38846538941ddad1f0b6b556f
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 60b0aa26e93d..75a8c243f52a 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -336,6 +336,7 @@ let
             description = "Build ffprobe executable";
           };
           qt-faststart = {
+            variant = full;
             description = "Build qt-faststart executable";
             internal = true; # Does not have a flag, needs its dir to be passed to make manually
           };
