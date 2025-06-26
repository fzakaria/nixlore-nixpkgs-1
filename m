From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: Make it possible to configure using Lua
Date: Thu, 26 Jun 2025 21:27:12 +0000
Message-ID: <410308.rc2170049592@nixpkgs.nixlore.dev>
In-Reply-To: <410308.patch.24df1ab44ac6@nixpkgs.nixlore.dev>
References: <410308@nixpkgs.nixlore.dev> <410308.patch.24df1ab44ac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410308#discussion_r2170049592
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/neovim.nix b/nixos/modules/programs/neovim.nix
> @@ -75,6 +75,9 @@ in
>            customRC = '''
>              " here your custom configuration goes!
>            ''';
> +          customLuaRC = '''
> +            -- or if you prefer Lua, your Lua configuration goes here!

This comment doesn't make sense if you consume it without `customRC` above it. I think it'd be good to make it more 'standalone' for search.nixos.org et al
