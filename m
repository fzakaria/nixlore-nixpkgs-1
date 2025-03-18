From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: improve README.md
Date: Tue, 18 Mar 2025 12:57:22 +0000
Message-ID: <390953.rc2000988631@nixpkgs.nixlore.dev>
In-Reply-To: <390953.patch.6d0bfdecb49f@nixpkgs.nixlore.dev>
References: <390953@nixpkgs.nixlore.dev> <390953.patch.6d0bfdecb49f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390953#discussion_r2000988631
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/README.md b/pkgs/by-name/ni/nixos-rebuild-ng/README.md
> @@ -73,22 +73,22 @@ all tools that expect it in that location should work.
> [...]
>  nix-shell -A nixos-rebuild-ng.devShell
>  ```
>  
>  The command above should automatically put you inside `src` directory, and you
>  can run:
>  
> -```console
> +```sh

Same.
