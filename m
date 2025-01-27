From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/fileSystems: fix mount(8) manpage links
Date: Mon, 27 Jan 2025 00:05:02 +0000
Message-ID: <377170.patch.15391ccd3ee0@nixpkgs.nixlore.dev>
In-Reply-To: <377170@nixpkgs.nixlore.dev>
References: <377170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377170/commits/15391ccd3ee0aed22c13888d7feb68e93dd4f6d5
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index 13e4a6681c56..8581a31d2c8e 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -300,7 +300,7 @@ in
       example = "32m";
       type = types.str;
       description = ''
-        Size limit for the /dev tmpfs. Look at mount(8), tmpfs size option,
+        Size limit for the /dev tmpfs. Look at {manpage}`mount(8)`, tmpfs size option,
         for the accepted syntax.
       '';
     };
@@ -310,7 +310,7 @@ in
       example = "256m";
       type = types.str;
       description = ''
-        Size limit for the /dev/shm tmpfs. Look at mount(8), tmpfs size option,
+        Size limit for the /dev/shm tmpfs. Look at {manpage}`mount(8)`, tmpfs size option,
         for the accepted syntax.
       '';
     };
@@ -320,7 +320,7 @@ in
       example = "256m";
       type = types.str;
       description = ''
-        Size limit for the /run tmpfs. Look at mount(8), tmpfs size option,
+        Size limit for the /run tmpfs. Look at {manpage}`mount(8)`, tmpfs size option,
         for the accepted syntax.
       '';
     };
