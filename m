From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sun, 07 Jul 2024 02:08:37 +0000
Message-ID: <307880.rc1667585377@nixpkgs.nixlore.dev>
In-Reply-To: <307880.patch.9f68d60b5c2a@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.patch.9f68d60b5c2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667585377
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cctools/meson.build b/pkgs/by-name/cc/cctools/meson.build
> @@ -0,0 +1,606 @@
> [...]
> +    link_with : [libstuff],
> +    sources : ['misc/strip.c']
> +)
> +install_man('man/nmedit.1')
> +
> +otool = executable(
> +    f'@target_prefix@otool',
> +    c_args : ['-DEFI_SUPPORT'],

```
DE09630E21CD621600C4ADA1

-DOTOOL
```
