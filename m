From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: support dm-verity
Date: Tue, 03 Sep 2024 15:17:29 +0000
Message-ID: <336983.rc1742253477@nixpkgs.nixlore.dev>
In-Reply-To: <336983.patch.d0213a75e0ac@nixpkgs.nixlore.dev>
References: <336983@nixpkgs.nixlore.dev> <336983.patch.d0213a75e0ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336983#discussion_r1742253477
X-GitHub-Login: philiptaron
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

I don't understand the empty modules section introduced here. All of the things below here look like modules -- some _also_ look like services, and in any case it doesn't seem related to `dm-verity`.
