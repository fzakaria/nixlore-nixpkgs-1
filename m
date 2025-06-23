From: "Nikita Krasnov" <nikita.nikita.krasnov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/README: suggest using `git add -A`
Date: Mon, 23 Jun 2025 11:14:59 +0000
Message-ID: <419227.patch.b598273a4045@nixpkgs.nixlore.dev>
In-Reply-To: <419227@nixpkgs.nixlore.dev>
References: <419227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419227/commits/b598273a40453dbb7933b1b353063466066f213d
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggest using `git add -A` instead of `git add .` as it is a little more robust.

https://stackoverflow.com/q/26042390/13749801
---
 pkgs/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/README.md b/pkgs/README.md
index edf3d9e3a63e..92adbddd786e 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -576,7 +576,7 @@ If you do need to do create this sort of patch file, one way to do so is with gi
 
     ```ShellSession
     $ git init
-    $ git add .
+    $ git add -A
     ```
 
 3. Edit some files to make whatever changes need to be included in the patch.
