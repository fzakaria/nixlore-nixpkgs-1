From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.mozilla-django-oidc: init at 4.0.1; peering-manager: add oidc support
Date: Thu, 06 Jun 2024 12:48:07 +0000
Message-ID: <278982.rc1629477376@nixpkgs.nixlore.dev>
In-Reply-To: <278982.rc1628906723@nixpkgs.nixlore.dev>
References: <278982@nixpkgs.nixlore.dev> <278982.rc1628906723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278982#discussion_r1629477376
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mozilla-django-oidc/default.nix b/pkgs/development/python-modules/mozilla-django-oidc/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  dependencies = [
> +    django
> +    josepy
> +    requests
> +    cryptography
> +  ];
> +
> +  pythonImportsCheck = [

What do you mean by proper tests? It's one of my first contributions (I've got a few PR's open but not a single one has been merged or really reviewed yet). I read the [python language framework docs](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck-using-pythonimportscheck) and checked other modules, and as far as I can tell, thats what most modules are doing.
