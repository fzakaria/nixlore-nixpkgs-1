From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bcachefs-tools: add johnrtitor as maintainer
Date: Wed, 17 Apr 2024 10:15:20 +0000
Message-ID: <304761.patch.44f481b46c05@nixpkgs.nixlore.dev>
In-Reply-To: <304761@nixpkgs.nixlore.dev>
References: <304761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304761/commits/44f481b46c05cdfa4c9b61524800f6ab05bbc6be
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/bcachefs-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
index 5f48b9d93e65..a8802afcb962 100644
--- a/pkgs/tools/filesystems/bcachefs-tools/default.nix
+++ b/pkgs/tools/filesystems/bcachefs-tools/default.nix
@@ -111,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Tool for managing bcachefs filesystems";
     homepage = "https://bcachefs.org/";
     license = licenses.gpl2Only;
-    maintainers = with maintainers; [ davidak Madouura ];
+    maintainers = with maintainers; [ davidak johnrtitor Madouura ];
     platforms = platforms.linux;
   };
 })
