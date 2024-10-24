From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: multiple workspaces; better pnpmInstallFlags
Date: Thu, 24 Oct 2024 10:08:31 +0000
Message-ID: <350751.rc1814690023@nixpkgs.nixlore.dev>
In-Reply-To: <350751.patch.09cec0f560e3@nixpkgs.nixlore.dev>
References: <350751@nixpkgs.nixlore.dev> <350751.patch.09cec0f560e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350751#discussion_r1814690023
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -459,24 +478,24 @@ Assuming the following directory structure, we can define `sourceRoot` and `pnpm
> 
>  #### PNPM Workspaces {#javascript-pnpm-workspaces}
> 
> -If you need to use a PNPM workspace for your project, then set `pnpmWorkspace = "<workspace project name>"` in your `pnpm.fetchDeps` call,
> -which will make PNPM only install dependencies for that workspace package.
> +If you need to use a PNPM workspace for your project, then set `pnpmWorkspaces = ["<workspace project name 1>" "<workspace project name 2>"]`, etc, in your `pnpm.fetchDeps` call,

```suggestion
If you need to use a PNPM workspace for your project, then set `pnpmWorkspaces = [ "<workspace project name 1>" "<workspace project name 2>" ]`, etc, in your `pnpm.fetchDeps` call,
```
