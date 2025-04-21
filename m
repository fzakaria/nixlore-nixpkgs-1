From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.sonarlint-nvim: init at 0-unstable-2025-04-18
Date: Mon, 21 Apr 2025 07:52:47 +0000
Message-ID: <377720.rc2052095256@nixpkgs.nixlore.dev>
In-Reply-To: <377720.patch.e8d0dba64483@nixpkgs.nixlore.dev>
References: <377720@nixpkgs.nixlore.dev> <377720.patch.e8d0dba64483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377720#discussion_r2052095256
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/sonarlint-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/sonarlint-nvim/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://gitlab.com/schrieveslaach/sonarlint.nvim";
> +    description = ''
> +      Extensions for the built-in Language Server Protocol support in Neovim (>= 0.8.0) for sonarlint-language-server (>= 2.16.0.65434).
> +    '';

```suggestion
    description = "Extensions for the built-in Language Server Protocol support in Neovim for sonarlint-language-server";
```
The versions can be removed.
Also, you shouldn't have a period at the end (https://nixos.org/manual/nixpkgs/unstable/#var-meta-description).
