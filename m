From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: multiple workspaces; better pnpmInstallFlags
Date: Thu, 24 Oct 2024 10:08:50 +0000
Message-ID: <350751.rc1814690494@nixpkgs.nixlore.dev>
In-Reply-To: <350751.patch.09cec0f560e3@nixpkgs.nixlore.dev>
References: <350751@nixpkgs.nixlore.dev> <350751.patch.09cec0f560e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350751#discussion_r1814690494
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -459,24 +478,24 @@ Assuming the following directory structure, we can define `sourceRoot` and `pnpm
> [...]
> +which will make PNPM only install dependencies for those workspace packages.
> 
>  For example:
> 
>  ```nix
>  ...
> -pnpmWorkspace = "@astrojs/language-server";
> +pnpmWorkspaces = ["@astrojs/language-server"];

```suggestion
pnpmWorkspaces = [ "@astrojs/language-server" ];
```
