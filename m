From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.django-rest-registration: fix build
Date: Thu, 28 Nov 2024 08:38:16 +0000
Message-ID: <359565.rc1861736167@nixpkgs.nixlore.dev>
In-Reply-To: <359565.rc1861657042@nixpkgs.nixlore.dev>
References: <359565@nixpkgs.nixlore.dev> <359565.rc1861657042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359565#discussion_r1861736167
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-rest-registration/default.nix b/pkgs/development/python-modules/django-rest-registration/default.nix
> @@ -7,23 +7,28 @@
> [...]
> +    repo = "django-rest-registration";
>      rev = "refs/tags/v${version}";
>      hash = "sha256-EaS1qN7GpfPPeSLwwQdVWSRO2dv0DG5LD7vnXckz4Bg=";
>    };
>  
> -  propagatedBuildInputs = [
> +  dependencies = [
> +    jwt

@sephii Done.
