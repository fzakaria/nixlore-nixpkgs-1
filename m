From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.rainbow-delimiters-nvim: unstable-2025-01-12 -> 0.8.0
Date: Tue, 11 Feb 2025 19:35:21 +0000
Message-ID: <380966.rc1951481744@nixpkgs.nixlore.dev>
In-Reply-To: <380966.rc1951465535@nixpkgs.nixlore.dev>
References: <380966@nixpkgs.nixlore.dev> <380966.rc1951465535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380966#discussion_r1951481744
X-GitHub-Login: khaneliman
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

I went back and forth in my head, I don't mind it being here to get stable updates until we figure out the stable pinning inside the main set. Not sure what everyone else thinks if we want to just roll back there again for unstable updates again
