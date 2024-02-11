From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/system/activation/capture-pty-to-journal.sh
Date: Sun, 11 Feb 2024 08:36:49 +0000
Message-ID: <287968.patch.39ca961146f1@nixpkgs.nixlore.dev>
In-Reply-To: <287968@nixpkgs.nixlore.dev>
References: <287968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287968/commits/39ca961146f12a0bc761d61c16851c88f341c915
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/capture-pty-to-journal.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/activation/capture-pty-to-journal.sh b/nixos/modules/system/activation/capture-pty-to-journal.sh
index 05577887e419..73f3913725b9 100755
--- a/nixos/modules/system/activation/capture-pty-to-journal.sh
+++ b/nixos/modules/system/activation/capture-pty-to-journal.sh
@@ -12,7 +12,7 @@ if [ -x "@runtimeShell@" ]; then export SHELL="@runtimeShell@"; fi;
 # journal has exploded or does not exist, such as in a container, chroot or
 # such cases.
 
-LABEL=${LABEL:-nixos-rebuild}
+LABEL="${LABEL:-nixos-rebuild}"
 # the cat >/dev/null is load bearing if systemd-cat fails to initialize,
 # because script does not like having its output fd hang up on it, and seems to
 # hang the terminal if that happens.
