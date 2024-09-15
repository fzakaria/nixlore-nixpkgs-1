From: "Valentin Gagarin" <valentin@gagarin.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Sun, 15 Sep 2024 07:50:56 +0000
Message-ID: <341995.patch.3e4a99091d0a@nixpkgs.nixlore.dev>
In-Reply-To: <341995@nixpkgs.nixlore.dev>
References: <341995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341995/commits/3e4a99091d0a474d133cde2c437fe9fc56b6154e
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/installation/installing.chapter.md   | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
index edf305fb04b1..8f37eb353937 100644
--- a/nixos/doc/manual/installation/installing.chapter.md
+++ b/nixos/doc/manual/installation/installing.chapter.md
@@ -496,9 +496,7 @@ Use the following commands:
     Retype new password: ***
     ```
 
-    If you have a user account declared in your `configuration.nix`
-    and plan to log in using this user, you should set a password
-    before rebooting, e.g. for the `alice` user:
+    If you have a user account declared in your `configuration.nix` and plan to log in using this user, set a password before rebooting, e.g. for the `alice` user:
 
     ```ShellSession
     # nixos-enter --root /mnt -c 'passwd alice'
@@ -523,14 +521,13 @@ Use the following commands:
     menu. This allows you to easily roll back to a previous
     configuration if something goes wrong.
 
-    Use your declared user account to log in. If you didn’t
-    declare one, you should still be able to log in using
-    the `root` user.
+    Use your declared user account to log in.
+    If you didn’t declare one, you should still be able to log in using the `root` user.
 
-    Note that some graphical display managers like SDDM do not
-    allow `root` login by default so you might
-    need to switch to TTY. Head to [](#sec-user-management)
-    for more info regarding declaring user accounts.
+    ::: {.note}
+    Some graphical display managers such as SDDM do not allow `root` login by default, so you might need to switch to TTY.
+    Refer to [](#sec-user-management) for details on declaring user accounts.
+    :::
 
     You may also want to install some software. This will be covered in
     [](#sec-package-management).
