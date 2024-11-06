From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwd: update settings documentation
Date: Wed, 06 Nov 2024 07:22:09 +0000
Message-ID: <352989.rc1830503253@nixpkgs.nixlore.dev>
In-Reply-To: <352989.patch.71f467fc8847@nixpkgs.nixlore.dev>
References: <352989@nixpkgs.nixlore.dev> <352989.patch.71f467fc8847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352989#discussion_r1830503253
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
> @@ -36,7 +36,7 @@ in
>  
>        description = ''
>          Options passed to iwd.
> -        See [here](https://iwd.wiki.kernel.org/networkconfigurationsettings) for supported options.
> +        See `man iwd.config` for supported options.

```suggestion
        See {manpage}`iwd.config(5)` for supported options.
```

We have support for manpages in the docs. :slightly_smiling_face:
