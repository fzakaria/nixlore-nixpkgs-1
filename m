From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: rename nvimSkipModule into nvimSkipModules
Date: Thu, 27 Mar 2025 03:56:51 +0000
Message-ID: <393379.rc2015563669@nixpkgs.nixlore.dev>
In-Reply-To: <393379.patch.03132457598d@nixpkgs.nixlore.dev>
References: <393379@nixpkgs.nixlore.dev> <393379.patch.03132457598d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393379#discussion_r2015563669
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/neovim.section.md b/doc/languages-frameworks/neovim.section.md
> @@ -170,13 +170,12 @@ To only check a specific module, add it manually to the plugin definition [overr
>    };
>  ```
>  Some plugins will have lua modules that require a user configuration to function properly or can contain optional lua modules that we dont want to test requiring.
> -We can skip specific modules using `nvimSkipModule`. Similar to `nvimRequireCheck`, it accepts a single string or a list of strings.
> -- `nvimSkipModule = MODULE;`
> -- `nvimSkipModule = [ MODULE1 MODULE2 ];`
> +We can skip specific modules using `nvimSkipModules`. Similar to `nvimRequireCheck`, it accepts a single string or a list of strings.

```suggestion
We can skip specific modules using `nvimSkipModules`. Similar to `nvimRequireCheck`, it accepts a list of strings.
```
