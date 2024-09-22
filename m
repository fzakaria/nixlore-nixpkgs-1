From: "Stephen" <stephenpauloswilson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Include how to identify device name
Date: Sun, 22 Sep 2024 00:47:52 +0000
Message-ID: <343625.patch.de363aed4f5b@nixpkgs.nixlore.dev>
In-Reply-To: <343625@nixpkgs.nixlore.dev>
References: <343625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343625/commits/de363aed4f5b7afe1cd99100c2363b21a3b40394
X-GitHub-Login: Tehvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/installation/installing.chapter.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
index 8f37eb353937..b927c7c0e877 100644
--- a/nixos/doc/manual/installation/installing.chapter.md
+++ b/nixos/doc/manual/installation/installing.chapter.md
@@ -220,6 +220,8 @@ The NixOS installer ships with multiple partitioning tools. The examples
 below use `parted`, but also provides `fdisk`, `gdisk`, `cfdisk`, and
 `cgdisk`.
 
+Use the command 'lsblk' to find the name of your 'disk' device.
+
 The recommended partition scheme differs depending if the computer uses
 *Legacy Boot* or *UEFI*.
 
