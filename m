From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] rclone: remove tomfitzhenry as maintainer
Date: Thu, 15 May 2025 13:31:33 +0000
Message-ID: <407356.patch.174377456dbe@nixpkgs.nixlore.dev>
In-Reply-To: <407356@nixpkgs.nixlore.dev>
References: <407356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407356/commits/174377456dbeb7fa6bd5e6e56ce0953e4e3e8e83
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/sync/rclone/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/sync/rclone/default.nix b/pkgs/applications/networking/sync/rclone/default.nix
index 1739968fea15..bdee2c1d3ce6 100644
--- a/pkgs/applications/networking/sync/rclone/default.nix
+++ b/pkgs/applications/networking/sync/rclone/default.nix
@@ -107,7 +107,6 @@ buildGoModule rec {
     mainProgram = "rclone";
     maintainers = with maintainers; [
       SuperSandro2000
-      tomfitzhenry
     ];
   };
 }
