From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pkgs/top-level/config.nix: add selinux support
Date: Sun, 06 Apr 2025 07:36:28 +0000
Message-ID: <396168.c2781286400@nixpkgs.nixlore.dev>
In-Reply-To: <396168@nixpkgs.nixlore.dev>
References: <396168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396168#issuecomment-2781286400
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There will be a NixOS test once these two land:
> 
>     * [nixos/selinux: init #396177](https://github.com/NixOS/nixpkgs/pull/396177)
> 
>     * [selinux-refpolicy: init 2.20250213 #396155](https://github.com/NixOS/nixpkgs/pull/396155)
> 
> 
> I don't want to rush pushing this out either which is why things are split out into multiple PR's. So far, from my own VM testing, I haven't ran into any issues. Once there's declarative policy generation then I think we can answer the question of how does SELinux affect people's machines.

Ah! That's valuable context, please mention these in the PR description in the future, if not making it part of the same PR. Trying to land these without any interlinking makes it hard to understand the global context of things, and this really is something that should probably better be landed as a whole.

I'd propose cherry-picking these commits into this PR, and closing the other two, so it can be reviewed as a whole.
