From: "Camilo Sampedro" <sampedro1903@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos/qbittorrent-nox: reword 24.05 release-notes entry
Date: Tue, 09 Jan 2024 00:11:26 +0000
Message-ID: <279716.patch.d19093de7412@nixpkgs.nixlore.dev>
In-Reply-To: <279716@nixpkgs.nixlore.dev>
References: <279716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279716/commits/d19093de74128418dc120af595bbb7776c6d3c9a
X-GitHub-Login: camilosampedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2405.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index 578d366ce1ca..45bc518b04ea 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -41,7 +41,7 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
 
 - [Clevis](https://github.com/latchset/clevis), a pluggable framework for automated decryption, used to unlock encrypted devices in initrd. Available as [boot.initrd.clevis.enable](#opt-boot.initrd.clevis.enable).
 
-- Systemd's service for [qbittorrent-nox](https://github.com/qbittorrent/qBittorrent), a headless version of `qbittorrent`, the bittorrent client. Available as [`services.qbittorrent-nox.enable`](#opt-services.qbittorrent-nox.enable), please refer to the rest of [`services.qbittorrent-nox`](#opt-services.qbittorrent-nox)
+- Systemd's service for [qbittorrent-nox](https://github.com/qbittorrent/qBittorrent), a headless version of `qbittorrent`, the bittorrent client. Available as [`services.qbittorrent-nox.enable`](#opt-services.qbittorrent-nox.enable), please refer to other configurations under [`services.qbittorrent-nox`](#opt-services.qbittorrent-nox).
 
 - [TuxClocker](https://github.com/Lurkki14/tuxclocker), a hardware control and monitoring program. Available as [programs.tuxclocker](#opt-programs.tuxclocker.enable).
 
