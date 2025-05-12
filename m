From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs: ZFS Event Daemon (zed) fails to start
Date: Mon, 12 May 2025 13:35:15 +0000
Message-ID: <406430.c2872609154@nixpkgs.nixlore.dev>
In-Reply-To: <406430@nixpkgs.nixlore.dev>
References: <406430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406430#issuecomment-2872609154
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you update ZFS without rebooting ? There is a recent bug when using mismatched kernel module version and userland tools version. So if you did update recently the solution might be to reboot.

https://github.com/openzfs/zfs/issues/17153
