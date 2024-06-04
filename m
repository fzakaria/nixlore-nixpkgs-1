From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add tailwindcss-colorizer-cmp.nvim to vimPlugins
Date: Tue, 04 Jun 2024 16:51:36 +0000
Message-ID: <295901.rc1626330336@nixpkgs.nixlore.dev>
In-Reply-To: <295901.patch.f66e65f4153e@nixpkgs.nixlore.dev>
References: <295901@nixpkgs.nixlore.dev> <295901.patch.f66e65f4153e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295901#discussion_r1626330336
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -10133,6 +10133,18 @@ final: prev:
> [...]
>  
> +  tailwindcss-colorizer-cmp-nvim = buildVimPlugin {
> +    pname = "tailwindcss-colorizer-cmp.nvim";
> +    version = "2023-09-09";
> +    src = fetchFromGitHub {
> +      owner = "roobert";
> +      repo = "tailwindcss-colorizer-cmp.nvim";
> +      rev = "bc25c56083939f274edcfe395c6ff7de23b67c50";

```suggestion
      rev = "3d3cd95e4a4135c250faf83dd5ed61b8e5502b86";
```
Latest version includes a bug fix from https://github.com/roobert/tailwindcss-colorizer-cmp.nvim/pull/13. Make sure to change the `version` and `sha256` as well.
