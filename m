From: "LostAttractor" <LostAttractor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.kernel.sysctl` not working in LXC containers
Date: Fri, 16 Feb 2024 03:22:23 +0000
Message-ID: <289174.c1947697496@nixpkgs.nixlore.dev>
In-Reply-To: <289174@nixpkgs.nixlore.dev>
References: <289174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289174#issuecomment-1947697496
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you able to you reproduce this with unstable? There are some improvements post 23.11 to the use of the lxc generator.

Yes, I'm already on latest unstable channel.
The channel information in metadata tab is incorrect because I'm using flakes.

There are many hard-coded FHS paths in distrobuilder.
Such as this line, that causes this problem:
https://github.com/lxc/distrobuilder/blob/main/distrobuilder/lxc.generator#L144
