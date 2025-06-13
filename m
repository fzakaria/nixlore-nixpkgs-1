From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.jsonfly-nvim: 2024-09-30 -> 2025-06-07
Date: Fri, 13 Jun 2025 11:42:22 +0000
Message-ID: <415792.rc2144919455@nixpkgs.nixlore.dev>
In-Reply-To: <415792.rc2143252082@nixpkgs.nixlore.dev>
References: <415792@nixpkgs.nixlore.dev> <415792.rc2143252082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415792#discussion_r2144919455
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/jsonfly-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/jsonfly-nvim/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  lib,
> +  fetchFromGitea,
> +  vimUtils,
> +  nix-update-script,
> +}:
> +vimUtils.buildVimPlugin {
> +  pname = "jsonfly.nvim";
> +  version = "2025-06-07";

> (Not sure why it isn't like this in the vim/plugins/generated.nix file)

Because the updater is extremely outdated, see #380691
