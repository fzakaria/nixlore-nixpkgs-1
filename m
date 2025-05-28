From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "android-studio: fix for bot not requesting maintainers"
Date: Wed, 28 May 2025 16:54:43 +0000
Message-ID: <411798.patch.efd04856d88d@nixpkgs.nixlore.dev>
In-Reply-To: <411798@nixpkgs.nixlore.dev>
References: <411798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411798/commits/efd04856d88dfa76653867a7b0c526bb2648b82b
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit d1c813727db4b6c3274afc6d8649ef23c939f32d.
---
 pkgs/applications/editors/android-studio/common.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index 00c4934e6c47..c3bbe5a74d13 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -344,7 +344,6 @@ let
             ."${channel}";
           mainProgram = pname;
           sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-          position = "pkgs/applications/editors/android-studio/common.nix:303";
         };
       }
       ''
