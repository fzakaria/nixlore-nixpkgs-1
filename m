From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: recommend usage of `--use-remote-sudo` when switching configurations
Date: Mon, 16 Sep 2024 16:45:17 +0000
Message-ID: <342338.rc1761492532@nixpkgs.nixlore.dev>
In-Reply-To: <342338.patch.8bf0396bf6c6@nixpkgs.nixlore.dev>
References: <342338@nixpkgs.nixlore.dev> <342338.patch.8bf0396bf6c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342338#discussion_r1761492532
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/changing-config.chapter.md b/nixos/doc/manual/installation/changing-config.chapter.md
> @@ -5,12 +5,13 @@ configuration of your machine. Whenever you've [changed
>  something](#ch-configuration) in that file, you should do
>  
>  ```ShellSession
> -# nixos-rebuild switch
> +$ nixos-rebuild switch --use-remote-sudo

Simply changing it to `--use-remote-sudo` may be a bit hassle, because it is difficult to explain to users why "remote" sudo appears here when we are obviously switching local machine. I haven't thought of a good solution yet (maybe modifying the flag is one)
