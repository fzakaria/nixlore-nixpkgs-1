From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/scx: init module
Date: Wed, 30 Oct 2024 19:35:50 +0000
Message-ID: <352300.rc1823268603@nixpkgs.nixlore.dev>
In-Reply-To: <352300.patch.d19bc236cffa@nixpkgs.nixlore.dev>
References: <352300@nixpkgs.nixlore.dev> <352300.patch.d19bc236cffa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352300#discussion_r1823268603
X-GitHub-Login: K900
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

"ramp up" -> "improve", but maybe just remove that entire sentence unless you have strong data to back it up.

"Requires ~~running~~ a Linux (capitalization) kernel ~~of~~ version 6.12 or later."
