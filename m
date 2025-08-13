From: "mushrowan" <mushrowan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/restic: zfs snapshots appear empty to restic and prepare/cleanup commands
Date: Wed, 13 Aug 2025 11:41:31 +0000
Message-ID: <415635.c3183466038@nixpkgs.nixlore.dev>
In-Reply-To: <415635@nixpkgs.nixlore.dev>
References: <415635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415635#issuecomment-3183466038
X-GitHub-Login: mushrowan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found an instance of a similar, possibly related issue with borgbackup, not on NixOS. So this seems possibly related to ZFS and/or the snapshot command itself.
Link: https://forums.truenas.com/t/borg-backup-and-issues-with-zfs-snapshot-content-only-available-after-some-delay/39392
