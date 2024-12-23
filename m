From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scx.full: remove aarch64-linux from badPlatforms
Date: Mon, 23 Dec 2024 10:07:06 +0000
Message-ID: <367591.patch.69e7a9257dc7@nixpkgs.nixlore.dev>
In-Reply-To: <367591@nixpkgs.nixlore.dev>
References: <367591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367591/commits/69e7a9257dc7817034dfac521ead98b9a6f78403
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builds on aarch64-linux now.

(cherry picked from commit 0f40303097696a5cbb31cc583ae37c79540aa80f)
---
 pkgs/os-specific/linux/scx/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/scx/default.nix b/pkgs/os-specific/linux/scx/default.nix
index 6e645f2f210e..fdac201f5a5f 100644
--- a/pkgs/os-specific/linux/scx/default.nix
+++ b/pkgs/os-specific/linux/scx/default.nix
@@ -21,7 +21,6 @@ let
       changelog = "https://github.com/sched-ext/scx/releases/tag/v${versionInfo.scx.version}";
       license = lib.licenses.gpl2Only;
       platforms = lib.platforms.linux;
-      badPlatforms = [ "aarch64-linux" ];
       maintainers = with lib.maintainers; [ johnrtitor ];
     };
   };
