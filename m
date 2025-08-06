From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Wed, 06 Aug 2025 19:31:48 +0000
Message-ID: <380691.rc2258088037@nixpkgs.nixlore.dev>
In-Reply-To: <380691.r3093902741@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.r3093902741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r2258088037
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/aliases.nix b/pkgs/applications/editors/vim/plugins/aliases.nix
> @@ -48,6 +48,7 @@ mapAliases (
>      solarized = vim-colors-solarized;
>      spacevim = throw "this distribution was unmaintained for the last 6 years, please use top-level 'spacevim'"; # added 2024-11-27
>      SpaceVim = throw "this distribution didn't work properly in vimPlugins, please use top-level 'spacevim' instead"; # added 2024-11-27
> +    sparkup = throw "the upstream repository got deleted"; # added 2025-08-06

Separate PR please
