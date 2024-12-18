From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware - rt8129 - error -ENODEV: unknown chip XID 688, contact r8169 maintainers (see MAINTAINERS file)
Date: Wed, 18 Dec 2024 09:25:59 +0000
Message-ID: <350679.c2550812694@nixpkgs.nixlore.dev>
In-Reply-To: <350679@nixpkgs.nixlore.dev>
References: <350679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350679#issuecomment-2550812694
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I suspect I personally can't use the unstable kernel because I need both zfs and nvidia to work on this machine, and those two things seem to be regularly broken with newish kernels.  But in principle, yes, unstable kernel would do the trick.
