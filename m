From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/README: Add function Inputs guidelines
Date: Thu, 25 Jul 2024 15:29:07 +0000
Message-ID: <329400.rc1691668771@nixpkgs.nixlore.dev>
In-Reply-To: <329400.patch.667f3a73f7ed@nixpkgs.nixlore.dev>
References: <329400@nixpkgs.nixlore.dev> <329400.patch.667f3a73f7ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329400#discussion_r1691668771
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -251,25 +251,42 @@ You, as the writer of documentation, are still in charge of its content.
> [...]
> +  Otherwise, just describe the single argument or start the arguments' definition list without introduction.
> +
> +  *`name`* (String)
>  
>    : The name of the resulting image.
>  
> -  `tag` (String; _optional_)
> +  *`config`* (Attribute set)

I also find the current convention `structured function argument` a bit weird. Maybe it is not documented here But its used relatively consistently everywhere. 
Example: 
https://github.com/NixOS/nixpkgs/blob/12cf457ec1bf74dbab75cbeef1f28865d69f6fe4/lib/generators.nix#L131

Do you want to change the convention to `config` (or whatever the actual name is) with `(Attribute Set)`-appendix ?
