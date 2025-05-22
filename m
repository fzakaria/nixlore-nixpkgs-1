From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openssh: re-add numinit as maintainer
Date: Thu, 22 May 2025 10:42:50 +0000
Message-ID: <409705.patch.6b961cfe3017@nixpkgs.nixlore.dev>
In-Reply-To: <409705@nixpkgs.nixlore.dev>
References: <409705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409705/commits/6b961cfe301778744e4e8a4a8e7685965dfa41d8
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got deleted in a treewide merge conflict resolution:

- Originally added: ef4ac4cc7bf8abf586a6d80efad9a4229f6dd998
- Deleted: f96ac2dcd68236d24b20f0f14e57e855673c5619
---
 pkgs/tools/networking/openssh/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
index 1c5b6a6e3893..c1e78916e3d9 100644
--- a/pkgs/tools/networking/openssh/default.nix
+++ b/pkgs/tools/networking/openssh/default.nix
@@ -40,7 +40,10 @@ in
       ./ssh-keysign-8.5.patch
     ];
     extraMeta = {
-      maintainers = [ lib.maintainers.philiptaron ];
+      maintainers = with lib.maintainers; [
+        philiptaron
+        numinit
+      ];
       teams = [ lib.teams.helsinki-systems ];
     };
   };
