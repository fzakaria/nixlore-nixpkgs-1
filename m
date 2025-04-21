From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.sonarlint-nvim: init at 0-unstable-2025-04-18
Date: Mon, 21 Apr 2025 11:41:58 +0000
Message-ID: <377720.rc2052297803@nixpkgs.nixlore.dev>
In-Reply-To: <377720.patch.e8d0dba64483@nixpkgs.nixlore.dev>
References: <377720@nixpkgs.nixlore.dev> <377720.patch.e8d0dba64483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377720#discussion_r2052297803
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/sonarlint-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/sonarlint-nvim/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  lib,
> +  vimUtils,
> +  fetchFromGitLab,
> +  nix-update-script,
> +}:
> +vimUtils.buildVimPlugin {
> +  pname = "sonarlint.nvim";
> +  version = "0-unstable-2025-04-21";

```suggestion
  version = "0-unstable-2025-04-18";
```
The [commit](https://gitlab.com/schrieveslaach/sonarlint.nvim/-/commit/0b78f1db800f9ba76f81de773ba09ce2222bdcc2) you are referencing below is from April 18th.
