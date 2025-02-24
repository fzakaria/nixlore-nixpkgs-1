From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.crate-nvim: 2025-02-07 -> 2025-02-20
Date: Mon, 24 Feb 2025 09:38:26 +0000
Message-ID: <384712.rc1967288954@nixpkgs.nixlore.dev>
In-Reply-To: <384712.patch.8d362a113062@nixpkgs.nixlore.dev>
References: <384712@nixpkgs.nixlore.dev> <384712.patch.8d362a113062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384712#discussion_r1967288954
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -3246,7 +3246,7 @@ final: prev:
>  
>    crates-nvim = buildVimPlugin {
>      pname = "crates.nvim";
> -    version = "2025-02-07";
> +    version = "0.6.0";
>      src = fetchFromGitHub {
>        owner = "saecki";
>        repo = "crates.nvim";

Could you change the hardcoded rev to a tag?
