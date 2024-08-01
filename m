From: "Kaleb Olson" <kalebroyolson+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remove NIX_PATH from nixos-install step
Date: Thu, 01 Aug 2024 03:03:17 +0000
Message-ID: <331433.patch.755f62daf364@nixpkgs.nixlore.dev>
In-Reply-To: <331433@nixpkgs.nixlore.dev>
References: <331433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331433/commits/755f62daf364aab0ab8933c3ce185546505e3611
X-GitHub-Login: frozenkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/installation/installing-from-other-distro.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/installation/installing-from-other-distro.section.md b/nixos/doc/manual/installation/installing-from-other-distro.section.md
index c52a8a3125c5..2d9818e6805c 100644
--- a/nixos/doc/manual/installation/installing-from-other-distro.section.md
+++ b/nixos/doc/manual/installation/installing-from-other-distro.section.md
@@ -125,7 +125,7 @@ The first steps to all these are the same:
     :::
 
     ```ShellSession
-    $ sudo PATH="$PATH" NIX_PATH="$HOME/.nix-defexpr/channels" `which nixos-install` --root /mnt
+    $ sudo PATH="$PATH" `which nixos-install` --root /mnt
     ```
 
     Again, please refer to the `nixos-install` step in
