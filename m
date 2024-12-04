From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zfs: warnIf kernel is not LTS, add LTS flag to kernels
Date: Wed, 04 Dec 2024 02:20:07 +0000
Message-ID: <361573.rc1868625407@nixpkgs.nixlore.dev>
In-Reply-To: <361573.rc1868472005@nixpkgs.nixlore.dev>
References: <361573@nixpkgs.nixlore.dev> <361573.rc1868472005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361573#discussion_r1868625407
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/linux-kernel.chapter.md b/nixos/doc/manual/configuration/linux-kernel.chapter.md
> @@ -133,3 +133,8 @@ This section was moved to the [Nixpkgs manual](https://nixos.org/nixpkgs/manual#
>  It's a common issue that the latest stable version of ZFS doesn't support the latest
>  available Linux kernel. It is recommended to use the latest available LTS that's compatible
>  with ZFS. Usually this is the default kernel provided by nixpkgs (i.e. `pkgs.linuxPackages`).
> +
> +:::{.note}
> +Using non-LTS releases with ZFS is *not supported* because it is likely to break.

Have there been a lot of issues getting opened? If so, I haven’t seen too many. More so that folks are confused, rather than demanding that it works. “It’s not supported by upstream” is a pretty easy way to end the issue, IMO. And I think that the eval warning will go a long way to reducing confusion.
