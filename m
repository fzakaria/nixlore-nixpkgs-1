From: "turtton(watagame)" <tiny.idea1859@turtton.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/systemd-boot-builder: remove comment
Date: Sat, 13 Jul 2024 02:16:35 +0000
Message-ID: <326695.patch.de5ec5bd55d7@nixpkgs.nixlore.dev>
In-Reply-To: <326695@nixpkgs.nixlore.dev>
References: <326695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326695/commits/de5ec5bd55d79f177db5ba175113033d267171bb
X-GitHub-Login: turtton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/boot/loader/systemd-boot/systemd-boot-builder.py      | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index bf756c4867c5..761dd0d4f8c0 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -314,7 +314,6 @@ def install_bootloader(args: argparse.Namespace) -> None:
         ).stdout
 
         # See status_binaries() in systemd bootctl.c for code which generates this
-        # Support multiple efi files
         installed_match = re.search(r"^\W+.*/EFI/(?:BOOT|systemd)/.*\.efi \(systemd-boot ([\d.]+[^)]*)\)$",
                       installed_out, re.IGNORECASE | re.MULTILINE)
 
