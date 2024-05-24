From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nvidia-settings: add aidalgol as maintainer
Date: Fri, 24 May 2024 21:57:22 +0000
Message-ID: <314403.patch.8abdd97edcc6@nixpkgs.nixlore.dev>
In-Reply-To: <314403@nixpkgs.nixlore.dev>
References: <314403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314403/commits/8abdd97edcc681c52e1fddea85dbea9df4fd4d1b
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e8c66dc41dd95c70718ba9f5ab34e9ebe23e49c4)
---
 pkgs/os-specific/linux/nvidia-x11/settings.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/settings.nix b/pkgs/os-specific/linux/nvidia-x11/settings.nix
index 8c328581f786..d0a372fe8afc 100644
--- a/pkgs/os-specific/linux/nvidia-x11/settings.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/settings.nix
@@ -147,6 +147,6 @@ stdenv.mkDerivation {
     license = licenses.unfreeRedistributable;
     platforms = nvidia_x11.meta.platforms;
     mainProgram = "nvidia-settings";
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = with maintainers; [ abbradar aidalgol ];
   };
 }
