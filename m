From: "Ahmed Ashraf" <71288979+pxlman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] xfox: add mainProgram
Date: Tue, 15 Jul 2025 18:28:18 +0000
Message-ID: <425528.patch.46a04bef6bce@nixpkgs.nixlore.dev>
In-Reply-To: <425528@nixpkgs.nixlore.dev>
References: <425528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425528/commits/46a04bef6bce6fb9db12b276172e957dfe6d7330
X-GitHub-Login: pxlman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/by-name/xf/xfox/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xf/xfox/package.nix b/pkgs/by-name/xf/xfox/package.nix
index 36c10f6ea5fa..53c7829a1a36 100644
--- a/pkgs/by-name/xf/xfox/package.nix
+++ b/pkgs/by-name/xf/xfox/package.nix
@@ -28,5 +28,6 @@ python3Packages.buildPythonApplication rec {
     maintainers = with lib.maintainers; [
       pxlman
     ];
+    mainProgram = "xfox";
   };
 }
