From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: Make all OVMF images from QEMU package available
Date: Tue, 14 Oct 2025 12:56:45 +0000
Message-ID: <421549.c3401674623@nixpkgs.nixlore.dev>
In-Reply-To: <421549@nixpkgs.nixlore.dev>
References: <421549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421549#issuecomment-3401674623
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting this is actually possible. The release timeline should read as follows

* From 2025-10-11: Changes to [release critical packages](https://nixos.github.io/release-wiki/Release-Critical-Packages.html) are restricted
* From 2025-10-25: Breaking changes to all packages except desktop environments are restricted

Also exceptions can be always requested. I'm not the one to call for a revert tho, I don't have the knowledge about this package.
