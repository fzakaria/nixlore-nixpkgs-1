From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.sonarlint-nvim: init at 0-unstable-2025-04-18
Date: Mon, 21 Apr 2025 07:54:31 +0000
Message-ID: <377720.rc2052096764@nixpkgs.nixlore.dev>
In-Reply-To: <377720.patch.e8d0dba64483@nixpkgs.nixlore.dev>
References: <377720@nixpkgs.nixlore.dev> <377720.patch.e8d0dba64483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377720#discussion_r2052096764
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/sonarlint-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/sonarlint-nvim/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  lib,
> +  vimUtils,
> +  fetchFromGitLab,
> +  nix-update-script,
> +}:
> +vimUtils.buildVimPlugin {
> +  pname = "sonarlint.nvim";
> +  version = "2025-04-21";

```suggestion
  version = "0-2025-04-21";
```
The version should always start with a number. Prepending a `0-` is what we do in these cases.
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
