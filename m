From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide: use new cargo fetcher
Date: Mon, 18 Nov 2024 06:56:26 +0000
Message-ID: <356862.rc1845977679@nixpkgs.nixlore.dev>
In-Reply-To: <356862.rc1845976041@nixpkgs.nixlore.dev>
References: <356862@nixpkgs.nixlore.dev> <356862.rc1845976041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356862#discussion_r1845977679
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/scx/scx_lavd/default.nix b/pkgs/os-specific/linux/scx/scx_lavd/default.nix
> @@ -8,7 +8,9 @@ mkScxScheduler "rust" {
>    schedulerName = "scx_lavd";
>  
>    cargoRoot = "scheds/rust/scx_lavd";
> -  cargoLock.lockFile = ./Cargo.lock;
> +  useFetchCargoVendor = true;

I simply run script for all file with `cargoLock`. Don't worry about it. I will remove it after all are done. Anyway, I'm still running it.

We should run nixpkgs-review after all because I see some package have different Cargo.lock from source and nixpkgs and some other corner case.
