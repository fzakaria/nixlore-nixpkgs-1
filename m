From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.jsonfly-nvim: 2024-09-30 -> 2025-06-07
Date: Fri, 13 Jun 2025 10:54:01 +0000
Message-ID: <415792.rc2144765519@nixpkgs.nixlore.dev>
In-Reply-To: <415792.rc2143252082@nixpkgs.nixlore.dev>
References: <415792@nixpkgs.nixlore.dev> <415792.rc2143252082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415792#discussion_r2144765519
X-GitHub-Login: wolfgangwalther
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

That's how we do versioning in nixpkgs for unstable (directly referencing git commits), see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning.

(Not sure why it isn't like this in the `vim/plugins/generated.nix` file)
