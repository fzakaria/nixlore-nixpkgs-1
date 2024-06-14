From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovim: take into account plugin dependencies
Date: Fri, 14 Jun 2024 08:25:07 +0000
Message-ID: <319325.rc1639466593@nixpkgs.nixlore.dev>
In-Reply-To: <319325.patch.7e1ae5e8bbb9@nixpkgs.nixlore.dev>
References: <319325@nixpkgs.nixlore.dev> <319325.patch.7e1ae5e8bbb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319325#discussion_r1639466593
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -24,6 +27,8 @@ let
>      , withNodeJs ? false
>      , withPerl ? false
>      , rubyEnv ? null
> +
> +    # wether to create symlinks in $out/bin/vi(m) -> $out/bin/nvim

quibble: typo

```suggestion
    # whether to create symlinks in $out/bin/vi(m) -> $out/bin/nvim
```
