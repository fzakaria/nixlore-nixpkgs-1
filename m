From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heimdal: 7.8.0 -> 7.8.0-unstable-2023-11-29, large cleanup
Date: Sat, 06 Jan 2024 21:24:27 +0000
Message-ID: <273807.rc1443857997@nixpkgs.nixlore.dev>
In-Reply-To: <273807.rc1428814298@nixpkgs.nixlore.dev>
References: <273807@nixpkgs.nixlore.dev> <273807.rc1428814298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273807#discussion_r1443857997
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kerberos/heimdal.nix b/pkgs/development/libraries/kerberos/heimdal.nix
> @@ -1,65 +1,119 @@
> [...]
> +    unzip
> +    which
> +  ];
>  
> -  ## ugly, X should be made an option
>    configureFlags = [
>      "--sysconfdir=/etc"
>      "--localstatedir=/var"

I'll check in a few days, I only have a Mac right now and it doesn't compile there (posted the log in another comment)
