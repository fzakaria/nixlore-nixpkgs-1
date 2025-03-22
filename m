From: "OluchiTheAnalyst" <OluchiTheAnalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: Fix outdated references in the NixOS manual
Date: Sat, 22 Mar 2025 01:42:00 +0000
Message-ID: <391626.rc2008610362@nixpkgs.nixlore.dev>
In-Reply-To: <391626.rc2006278308@nixpkgs.nixlore.dev>
References: <391626@nixpkgs.nixlore.dev> <391626.rc2006278308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391626#discussion_r2008610362
X-GitHub-Login: OluchiTheAnalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-documentation.chapter.md b/nixos/doc/manual/development/writing-documentation.chapter.md
> @@ -11,12 +11,12 @@ The sources of the [](#book-nixos-manual) are in the
> [...]
> -You can quickly validate your edits with `make`:
> +You can quickly validate your edits with `devmode`:
>  
>  ```ShellSession
>  $ cd /path/to/nixpkgs/nixos/doc/manual
>  $ nix-shell
> -nix-shell$ devmode
> +[nix-shell:~]$ devmode

Hi @drupol 
I've updated the PR title and commit message as requested. Let me know if any further changes are needed.
