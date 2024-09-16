From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: recommend usage of `--use-remote-sudo` when switching configurations
Date: Mon, 16 Sep 2024 17:31:27 +0000
Message-ID: <342338.rc1761572772@nixpkgs.nixlore.dev>
In-Reply-To: <342338.rc1761492532@nixpkgs.nixlore.dev>
References: <342338@nixpkgs.nixlore.dev> <342338.rc1761492532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342338#discussion_r1761572772
X-GitHub-Login: cafkafk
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

modifying the flag is mildly expensive since it's a breaking change, may be possible to just create another flag that aliases it and name it e.g. `--sudo`?

I feel like this adding such a flag should be taken up in a separate issue, but I do agree that a slight explanation of the flag name being so odd would be helpful to include in this PR.
