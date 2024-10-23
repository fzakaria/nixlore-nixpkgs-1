From: "Mastermindaxe" <Mastermindaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] netbox: 3.7.8 -> 4.1.3
Date: Wed, 23 Oct 2024 07:27:19 +0000
Message-ID: <331750.rc1812053058@nixpkgs.nixlore.dev>
In-Reply-To: <331750.rc1811557541@nixpkgs.nixlore.dev>
References: <331750@nixpkgs.nixlore.dev> <331750.rc1811557541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331750#discussion_r1812053058
X-GitHub-Login: Mastermindaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-mptt/default.nix b/pkgs/development/python-modules/django-mptt/default.nix
> @@ -2,35 +2,34 @@
> [...]
> -  version = "0.13.4";
> -  format = "setuptools";
> +  version = "0.16";
> +  pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = pname;

Can I ask why this change is needed? I don't understand the need to hardcode this. Trying to get the hang of "why we do things how we do things" 😄
