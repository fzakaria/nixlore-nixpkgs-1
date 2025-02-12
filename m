From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.rainbow-delimiters-nvim: unstable-2025-01-12 -> 0.8.0
Date: Wed, 12 Feb 2025 15:06:35 +0000
Message-ID: <380966.rc1952842600@nixpkgs.nixlore.dev>
In-Reply-To: <380966.rc1951465535@nixpkgs.nixlore.dev>
References: <380966@nixpkgs.nixlore.dev> <380966.rc1951465535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380966#discussion_r1952842600
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/rainbow-delimiters-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/rainbow-delimiters-nvim/default.nix
> @@ -1,18 +1,21 @@
> [...]
> +in
>  vimUtils.buildVimPlugin {
>    pname = "rainbow-delimiters.nvim";
> -  version = "unstable-2025-01-12";
> +  inherit version;
>  
> -  src = fetchFromGitLab {
> +  src = fetchFromGitHub {

Oh wait, GItHub is just a mirror

https://github.com/HiPhish/rainbow-delimiters.nvim/pull/105#issuecomment-2016751535

We should not use mirrors without a reason, and instead target the main developer platform (IMO)
