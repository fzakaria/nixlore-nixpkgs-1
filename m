From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vim*: organize
Date: Mon, 24 Mar 2025 21:35:00 +0000
Message-ID: <392471.rc2010958078@nixpkgs.nixlore.dev>
In-Reply-To: <392471.rc2010956857@nixpkgs.nixlore.dev>
References: <392471@nixpkgs.nixlore.dev> <392471.rc2010956857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392471#discussion_r2010958078
X-GitHub-Login: khaneliman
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

Good find :) Gonna try adding it back to list with that url
