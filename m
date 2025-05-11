From: "Tatyana Golovizina" <toplider888@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: Fix required disk size for installing in a VirtualBox guest
Date: Sun, 11 May 2025 11:30:04 +0000
Message-ID: <406149.patch.4a55cd73bfbd@nixpkgs.nixlore.dev>
In-Reply-To: <406149@nixpkgs.nixlore.dev>
References: <406149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406149/commits/4a55cd73bfbdc204861caae71b8319e554d1ce69
X-GitHub-Login: Tsalair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The manual says that you need at least 8 GB of disk to install in Virtualbox, but the installer returns an error and says that you need at least 10 GB.
---
 .../manual/installation/installing-virtualbox-guest.section.md  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/installation/installing-virtualbox-guest.section.md b/nixos/doc/manual/installation/installing-virtualbox-guest.section.md
index a887a923e57f..19713761e9a0 100644
--- a/nixos/doc/manual/installation/installing-virtualbox-guest.section.md
+++ b/nixos/doc/manual/installation/installing-virtualbox-guest.section.md
@@ -8,7 +8,7 @@ up a VirtualBox guest, follow these instructions:
 
 1.  Base Memory Size: 768 MB or higher.
 
-1.  New Hard Disk of 8 GB or higher.
+1.  New Hard Disk of 10 GB or higher.
 
 1.  Mount the CD-ROM with the NixOS ISO (by clicking on CD/DVD-ROM)
 
