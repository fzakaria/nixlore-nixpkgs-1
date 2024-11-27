From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-rebuild-ng: implement `--target-host`
Date: Wed, 27 Nov 2024 11:25:29 +0000
Message-ID: <359097.rc1860491001@nixpkgs.nixlore.dev>
In-Reply-To: <359097.rc1860468195@nixpkgs.nixlore.dev>
References: <359097@nixpkgs.nixlore.dev> <359097.rc1860468195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359097#discussion_r1860491001
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
> @@ -112,7 +112,7 @@ def parser_warn(msg):
>  
>      # TODO: use deprecated=True in Python >=3.13
>      if args.no_ssh_tty:
> -        parser_warn("--no-ssh-tty deprecated, SSH's pseudo-TTY is never used anymore")
> +        parser_warn("--no-ssh-tty deprecated, SSH's TTY is never used anymore")

Oh, I see. I misread the code earlier.
