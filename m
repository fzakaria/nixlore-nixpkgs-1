From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Note on how to use shadowSetup with buildLayeredImage
Date: Thu, 25 Jan 2024 15:09:13 +0000
Message-ID: <267220.rc1466515497@nixpkgs.nixlore.dev>
In-Reply-To: <267220.patch.df2bdbfca7d3@nixpkgs.nixlore.dev>
References: <267220@nixpkgs.nixlore.dev> <267220.patch.df2bdbfca7d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267220#discussion_r1466515497
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -370,6 +370,19 @@ buildImage {
> [...]
>  
> +When using `buildLayeredImage`, you can put this in `fakeRootCommands` if you `enableFakechroot`:
> +```nix
> +buildLayeredImage {
> +  name = "shadow-layered";
> +
> +  fakeRootCommands = ''
> +    #!${pkgs.runtimeShell}

```suggestion
```
