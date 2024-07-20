From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.triton*: 2.1.0 -> 3.0.0
Date: Sat, 20 Jul 2024 15:15:37 +0000
Message-ID: <328247.rc1685466619@nixpkgs.nixlore.dev>
In-Reply-To: <328247.rc1685460180@nixpkgs.nixlore.dev>
References: <328247@nixpkgs.nixlore.dev> <328247.rc1685460180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328247#discussion_r1685466619
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
> @@ -30,33 +29,20 @@ let
> [...]
> -  version = "2.1.0";
> +  version = "3.0.0";
>    pyproject = true;
>  
>    src = fetchFromGitHub {
> -    owner = "openai";
> +    owner = "triton-lang";
>      repo = pname;

thats actually from your original code xD. but I can fix it.
