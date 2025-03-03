From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/glitchtip: init module
Date: Mon, 03 Mar 2025 22:58:50 +0000
Message-ID: <386013.rc1978358515@nixpkgs.nixlore.dev>
In-Reply-To: <386013.rc1976404679@nixpkgs.nixlore.dev>
References: <386013@nixpkgs.nixlore.dev> <386013.rc1976404679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386013#discussion_r1978358515
X-GitHub-Login: SuperSandro2000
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

see above comment
