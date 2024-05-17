From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/28] make description internal
Date: Fri, 17 May 2024 12:01:31 +0000
Message-ID: <312432.patch.c2afc380ac8a@nixpkgs.nixlore.dev>
In-Reply-To: <312432@nixpkgs.nixlore.dev>
References: <312432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312432/commits/c2afc380ac8ac5a90572e2621bdaeded3c427a7f
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 3971ddc95419..2c7dd059e351 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -241,6 +241,7 @@ let
             type = with lib.types; nullOr str;
             default = null;
             readOnly = true;
+            internal = true;
           };
 
           internal = lib.mkEnableOption "" // lib.mkOption {
