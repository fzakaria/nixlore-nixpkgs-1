From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/glitchtip: init module
Date: Sat, 01 Mar 2025 16:11:15 +0000
Message-ID: <386013.rc1976444070@nixpkgs.nixlore.dev>
In-Reply-To: <386013.rc1976404679@nixpkgs.nixlore.dev>
References: <386013@nixpkgs.nixlore.dev> <386013.rc1976404679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386013#discussion_r1976444070
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-organizations/default.nix b/pkgs/development/python-modules/django-organizations/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  dependencies = [
> +    django
> +    django-extensions
> +  ];
> +
> +  pythonImportsCheck = [ "organizations" ];
> +

Testing this would require setting up a full django environment
