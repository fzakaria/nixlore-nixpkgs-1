From: "youwen5" <youwen5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] sleek-todo: use ozone layer on wayland
Date: Fri, 28 Mar 2025 01:07:36 +0000
Message-ID: <393828.rc2017776734@nixpkgs.nixlore.dev>
In-Reply-To: <393828.r2724029902@nixpkgs.nixlore.dev>
References: <393828@nixpkgs.nixlore.dev> <393828.r2724029902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393828#discussion_r2017776734
X-GitHub-Login: youwen5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/sleek-todo/package.nix b/pkgs/by-name/sl/sleek-todo/package.nix
> @@ -68,6 +68,9 @@ else
>        ;
>  
>      extraInstallCommands = ''
> +      source "${makeWrapper}/nix-support/setup-hook"

```suggestion

```

Don't call the setup hook manually.
