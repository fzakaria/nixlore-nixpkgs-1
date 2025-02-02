From: "LucasFA" <23667494+LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: remove usage of sudo as root user
Date: Sun, 02 Feb 2025 14:29:19 +0000
Message-ID: <378837.patch.db915e33829c@nixpkgs.nixlore.dev>
In-Reply-To: <378837@nixpkgs.nixlore.dev>
References: <378837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378837/commits/db915e33829c9e9a157d2416f72059c8c9910df0
X-GitHub-Login: LucasFA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/borgbackup.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/borgbackup.md b/nixos/modules/services/backup/borgbackup.md
index 8ae869308bb8..11cf0c2ce746 100644
--- a/nixos/modules/services/backup/borgbackup.md
+++ b/nixos/modules/services/backup/borgbackup.md
@@ -52,7 +52,7 @@ because the specified keys are restricted to running borg serve and can only
 access this single repository. You need the output of the generate pub file.
 
 ```ShellSession
-# sudo ssh-keygen -N '' -t ed25519 -f /run/keys/id_ed25519_my_borg_repo
+# ssh-keygen -N '' -t ed25519 -f /run/keys/id_ed25519_my_borg_repo
 # cat /run/keys/id_ed25519_my_borg_repo
 ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAID78zmOyA+5uPG4Ot0hfAy+sLDPU1L4AiIoRYEIVbbQ/ root@nixos
 ```
