From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.jaxtyping: 0.2.28 -> 0.2.31
Date: Fri, 28 Jun 2024 06:25:07 +0000
Message-ID: <315102.rc1658217467@nixpkgs.nixlore.dev>
In-Reply-To: <315102.rc1658000426@nixpkgs.nixlore.dev>
References: <315102@nixpkgs.nixlore.dev> <315102.rc1658000426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315102#discussion_r1658217467
X-GitHub-Login: GaetanLepage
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

Indeed I missed that...
