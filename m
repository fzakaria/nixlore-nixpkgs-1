From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyglet: add darwin support
Date: Wed, 25 Jun 2025 11:24:45 +0000
Message-ID: <418779.rc2166479008@nixpkgs.nixlore.dev>
In-Reply-To: <418779.rc2166238786@nixpkgs.nixlore.dev>
References: <418779@nixpkgs.nixlore.dev> <418779.rc2166238786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418779#discussion_r2166479008
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyglet/default.nix b/pkgs/development/python-modules/pyglet/default.nix
> @@ -95,9 +126,16 @@ buildPythonPackage rec {
>  
>    nativeCheckInputs = [ pytestCheckHook ];
>  
> -  preCheck = ''
> -    export PYGLET_HEADLESS=True
> -  '';
> +  preCheck =
> +    if

Done! Thanks for the tip
