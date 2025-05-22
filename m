From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] devmode: remove `--print-events` for `watchexec`
Date: Thu, 22 May 2025 13:19:44 +0000
Message-ID: <409766.patch.7ae5c328e4d5@nixpkgs.nixlore.dev>
In-Reply-To: <409766@nixpkgs.nixlore.dev>
References: <409766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409766/commits/7ae5c328e4d5bb37dff9e4f90018cb1aa0bb3d4e
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devmode/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/de/devmode/package.nix b/pkgs/by-name/de/devmode/package.nix
index 62cd74d9cf29..a80bd9bc0349 100644
--- a/pkgs/by-name/de/devmode/package.nix
+++ b/pkgs/by-name/de/devmode/package.nix
@@ -61,7 +61,6 @@ let
       watchexec \
         --shell=none \
         --restart \
-        --print-events \
         build-and-link
     '';
   };
