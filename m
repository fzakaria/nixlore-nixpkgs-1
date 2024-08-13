From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ceph: Add nh2 to maintainers
Date: Tue, 13 Aug 2024 03:33:10 +0000
Message-ID: <334286.patch.2f67c13015d0@nixpkgs.nixlore.dev>
In-Reply-To: <334286@nixpkgs.nixlore.dev>
References: <334286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334286/commits/2f67c13015d03382927e69a0b0b293d1d1b3e6f6
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/ceph/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
index 3a9c513e566d..af1ce33f73fc 100644
--- a/pkgs/tools/filesystems/ceph/default.nix
+++ b/pkgs/tools/filesystems/ceph/default.nix
@@ -142,7 +142,7 @@ let
      homepage = "https://ceph.io/en/";
      inherit description;
      license = with lib.licenses; [ lgpl21 gpl2Only bsd3 mit publicDomain ];
-     maintainers = with lib.maintainers; [ adev ak johanot krav ];
+     maintainers = with lib.maintainers; [ adev ak johanot krav nh2 ];
      platforms = [ "x86_64-linux" "aarch64-linux" ];
    };
 
