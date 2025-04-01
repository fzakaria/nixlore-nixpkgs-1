From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnsprcy : 0.2.0 -> 0.3.2
Date: Tue, 01 Apr 2025 08:11:40 +0000
Message-ID: <395109.rc2022368974@nixpkgs.nixlore.dev>
In-Reply-To: <395109@nixpkgs.nixlore.dev>
References: <395109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395109#discussion_r2022368974
X-GitHub-Login: eljamm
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

This PR shouldn't touch the documentation. Could you drop the commit for this, please?
