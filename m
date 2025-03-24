From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vim*: organize
Date: Mon, 24 Mar 2025 21:34:02 +0000
Message-ID: <392471.rc2010956857@nixpkgs.nixlore.dev>
In-Reply-To: <392471@nixpkgs.nixlore.dev>
References: <392471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392471#discussion_r2010956857
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/VimCompletesMe/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/VimCompletesMe/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  vimUtils,
> +}:
> +# The GitHub repository returns 404, which breaks the update script
> +vimUtils.buildVimPlugin {
> +  pname = "VimCompletesMe";
> +  version = "2022-02-18";
> +  src = fetchFromGitHub {
> +    owner = "ackyshake";

seems like it lives on at https://github.com/vim-scripts/VimCompletesMe ?
