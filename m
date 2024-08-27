From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.scipy: 1.14.0 -> 1.14.1
Date: Tue, 27 Aug 2024 15:30:29 +0000
Message-ID: <336290.c2312884606@nixpkgs.nixlore.dev>
In-Reply-To: <336290@nixpkgs.nixlore.dev>
References: <336290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336290#issuecomment-2312884606
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you use this opportunity to:
> 
>     * `nativeBuildInputs` -> `build-system`
> 
>     * `propagatedBuildInputs` -> `dependencies`
> 
>     * remove the `with lib;` from `meta`
> 
>     * Organize the inputs in [this style](https://nixos.org/manual/nixpkgs/stable/#buildpythonpackage-function)
> 
> 
> Not mandatory, but as we don't touch this derivation too often it might be a good idea.

Good idea. Thanks :) Will merge when CI is mostly green.
