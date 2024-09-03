From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: support dm-verity
Date: Tue, 03 Sep 2024 16:14:40 +0000
Message-ID: <336983.rc1742336444@nixpkgs.nixlore.dev>
In-Reply-To: <336983.rc1742253477@nixpkgs.nixlore.dev>
References: <336983@nixpkgs.nixlore.dev> <336983.rc1742253477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336983#discussion_r1742336444
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -31,8 +31,13 @@
> [...]
>    `services.displayManager.ly.settings` to generate `/etc/ly/config.ini`
>  
> +- Support for mounting filesystems from block devices protected with [dm-verity](https://docs.kernel.org/admin-guide/device-mapper/verity.html)
> +  was added through the `boot.initrd.systemd.dmVerity` option.
> +
>  ## New Modules {#sec-release-24.11-new-modules}
>  
> +## New Services {#sec-release-24.11-new-services}

This is Git merge resolution carnage. The heading was from services to modules renamed.

Edit: I have no idea how I ended up with that poetic word order but I like it so I’m keeping it.
