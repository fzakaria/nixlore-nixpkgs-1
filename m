From: "happenslol" <happenslol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs: ZFS Event Daemon (zed) fails to start
Date: Mon, 12 May 2025 16:00:50 +0000
Message-ID: <406430.c2873140667@nixpkgs.nixlore.dev>
In-Reply-To: <406430@nixpkgs.nixlore.dev>
References: <406430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406430#issuecomment-2873140667
X-GitHub-Login: happenslol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you update ZFS without rebooting ? There is a recent bug when using mismatched kernel module version and userland tools version. So if you did update recently the solution might be to reboot.
> 
> [openzfs/zfs#17153](https://github.com/openzfs/zfs/issues/17153)

Possibly - I'll try and report back. Thank you!
