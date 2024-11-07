From: "phrmendes" <phrmendes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.snacks-nvim: init at 2024-11-07
Date: Thu, 07 Nov 2024 17:36:08 +0000
Message-ID: <354276.rc1833109135@nixpkgs.nixlore.dev>
In-Reply-To: <354276.rc1833106193@nixpkgs.nixlore.dev>
References: <354276@nixpkgs.nixlore.dev> <354276.rc1833106193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354276#discussion_r1833109135
X-GitHub-Login: phrmendes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -11146,6 +11146,18 @@ final: prev:
> [...]
> +  snacks-nvim = buildVimPlugin {
> +    pname = "snacks.nvim";
> +    version = "2024-11-07";
> +    src = fetchFromGitHub {
> +      owner = "folke";
> +      repo = "snacks.nvim";
> +      rev = "334895c5bb2ed04f65800abaeb91ccb0487b0f1f";
> +      sha256 = "uKAdjRLUtKi6FlE0IHGlnW0Bv2hQhoTRiarvwyU0YaE="

Fixed.
