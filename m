From: "christianlask" <christianlask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS import hanging at boot
Date: Sun, 24 Mar 2024 12:15:25 +0000
Message-ID: <292293.c2016790083@nixpkgs.nixlore.dev>
In-Reply-To: <292293@nixpkgs.nixlore.dev>
References: <292293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292293#issuecomment-2016790083
X-GitHub-Login: christianlask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this issue running `a6a71ed2949881b4bf0b0e51981a39cfc74ffc4f` right now.

It additionally hangs whilst trying to `zfs-auto-snapshot` during boot.
