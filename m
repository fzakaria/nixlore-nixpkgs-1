From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.jaxtyping: 0.2.28 -> 0.2.31
Date: Fri, 28 Jun 2024 01:32:18 +0000
Message-ID: <315102.rc1658000426@nixpkgs.nixlore.dev>
In-Reply-To: <315102.patch.948886b42b51@nixpkgs.nixlore.dev>
References: <315102@nixpkgs.nixlore.dev> <315102.patch.948886b42b51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315102#discussion_r1658000426
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxtyping/default.nix b/pkgs/development/python-modules/jaxtyping/default.nix
> @@ -30,15 +30,15 @@ let
> [...]
>        pythonRelaxDepsHook
>      ];
>  
> -    propagatedBuildInputs = [
> +    dependencies = [
>        numpy
>        typeguard
>        typing-extensions

```suggestion
      typeguard
```
https://github.com/patrick-kidger/jaxtyping/compare/v0.2.28...v0.2.31#diff-50c86b7ed8ac2cf95bd48334961bf0530cdc77b5a56f852c5c61b89d735fd711R26
