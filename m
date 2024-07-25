From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/README: Add function Inputs guidelines
Date: Thu, 25 Jul 2024 15:11:15 +0000
Message-ID: <329400.rc1691635531@nixpkgs.nixlore.dev>
In-Reply-To: <329400.patch.667f3a73f7ed@nixpkgs.nixlore.dev>
References: <329400@nixpkgs.nixlore.dev> <329400.patch.667f3a73f7ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329400#discussion_r1691635531
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -251,25 +251,42 @@ You, as the writer of documentation, are still in charge of its content.
> [...]
>  
> -  `name` (String)
> +  ## Inputs {#pkgs-coolFunction-inputs}
> +
> +  If something's special about `coolFunction`'s general argument handling, you can say so here.
> +  Otherwise, just describe the single argument or start the arguments' definition list without introduction.
> +
> +  *`name`* (String)

```suggestion
  `name` (String)
```

I've mostly not seen the *bold* style
