From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vim*: organize
Date: Mon, 24 Mar 2025 21:41:56 +0000
Message-ID: <392471.rc2010965525@nixpkgs.nixlore.dev>
In-Reply-To: <392471.rc2010959468@nixpkgs.nixlore.dev>
References: <392471@nixpkgs.nixlore.dev> <392471.rc2010959468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392471#discussion_r2010965525
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/bitbake-vim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/bitbake-vim/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sblumentritt";
> +    repo = "bitbake.vim";
> +    rev = "faddca1e8768b10c80ee85221fb51a560df5ba45";
> +    sha256 = "1hfly2vxhhvjdiwgfz58hr3523kf9z71i78vk168n3kdqp5vkwrp";
> +  };
> +
> +  meta.homepage = "https://github.com/sblumentritt/bitbake.vim/";

Should we redirect this to https://github.com/kergoth/vim-bitbake ?
