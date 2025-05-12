From: "happenslol" <happenslol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs: ZFS Event Daemon (zed) fails to start
Date: Mon, 12 May 2025 17:47:50 +0000
Message-ID: <406430.c2873449685@nixpkgs.nixlore.dev>
In-Reply-To: <406430@nixpkgs.nixlore.dev>
References: <406430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406430#issuecomment-2873449685
X-GitHub-Login: happenslol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had this issue quite a few times in the last weeks - almost every time I updated. Is the implication that switching to a new configuration will always fail when ZFS is updated, since the kernel module is not updated but the userland tools are during a switch? That doesn't seem great...
