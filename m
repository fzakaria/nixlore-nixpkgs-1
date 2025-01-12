From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: give neovim its own neovim.section.md
Date: Sun, 12 Jan 2025 05:35:45 +0000
Message-ID: <373090.rc1912371619@nixpkgs.nixlore.dev>
In-Reply-To: <373090.patch.ec51c28cbd6e@nixpkgs.nixlore.dev>
References: <373090@nixpkgs.nixlore.dev> <373090.patch.ec51c28cbd6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373090#discussion_r1912371619
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/neovim.section.md b/doc/languages-frameworks/neovim.section.md
> @@ -0,0 +1,107 @@
> [...]
> +It accepts a single string for a module, or a list of module strings to test.
> +- `nvimRequireCheck = MODULE;`
> +- `nvimRequireCheck = [ MODULE1 MODULE2 ];`
> +
> +When `nvimRequireCheck` is not specified, we will search the plugin's directory for lua modules to attempt loading. This quick smoke test can catch obvious dependency errors that might be missed.
> +The check hook will fail the build if any failures are detected to encourage inspecting the logs to identify potential issues.
> +
> +If you would like to only check a specific module, this can be manually added through plugin definition overrides in the [overrides.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vim/plugins/overrides.nix).

```suggestion
If you would like to only check a specific module, it can be added manually via the plugin definition overrides in [overrides.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vim/plugins/overrides.nix).
```
