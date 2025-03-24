From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vim*: organize
Date: Mon, 24 Mar 2025 21:34:01 +0000
Message-ID: <392471.rc2010956847@nixpkgs.nixlore.dev>
In-Reply-To: <392471.rc2010956324@nixpkgs.nixlore.dev>
References: <392471@nixpkgs.nixlore.dev> <392471.rc2010956324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392471#discussion_r2010956847
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/Spacegray-vim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/Spacegray-vim/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  vimUtils,
> +}:
> +# The GitHub repository returns 404, which breaks the update script
> +vimUtils.buildVimPlugin {
> +  pname = "Spacegray.vim";
> +  version = "2021-07-06";
> +  src = fetchFromGitHub {
> +    owner = "ackyshake";

Thanks for spotting that, will move it to aliases
