From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/scx: init module
Date: Wed, 30 Oct 2024 19:53:22 +0000
Message-ID: <352300.rc1823302454@nixpkgs.nixlore.dev>
In-Reply-To: <352300.rc1823268603@nixpkgs.nixlore.dev>
References: <352300@nixpkgs.nixlore.dev> <352300.rc1823268603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352300#discussion_r1823302454
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -27,6 +27,9 @@
>    This also allows configuring runtime settings of AMDVLK and enabling experimental features.
>  - The `moonlight-qt` package ([Moonlight game streaming](https://moonlight-stream.org/)) now has HDR support on Linux systems.
>  
> +- [Sched-ext](https://github.com/sched-ext/scx), a Linux kernel feature to run schedulers in userspace, is now available [services.scx](options.html#opt-services.scx.enable).
> +  This can ramp up performance in certain workloads like gaming. Requires running a linux kernel of version 6.12 or later.

> but maybe just remove that entire sentence unless you have strong data to back it up.

I don't have the patience to generate graphs nor I will look for benchmarks. But I observed low to none lag when browsing my system, watching HDR videos, all while compiling a kernel for instance. Again, this was my on my own setup.

Upstream claims this though, with a [video reference](https://github.com/sched-ext/scx?tab=readme-ov-file#sched_ext-schedulers-and-tools).
