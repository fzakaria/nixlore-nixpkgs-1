From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] froide-govplan: 0-unstable-2025-01-27 -> 0-unstable-2025-06-25
Date: Mon, 07 Jul 2025 13:50:35 +0000
Message-ID: <422026.rc2190184124@nixpkgs.nixlore.dev>
In-Reply-To: <422026.patch.9f863f5c56ec@nixpkgs.nixlore.dev>
References: <422026@nixpkgs.nixlore.dev> <422026.patch.9f863f5c56ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422026#discussion_r2190184124
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-allauth/default.nix b/pkgs/development/python-modules/django-allauth/default.nix
> @@ -40,16 +40,17 @@
> [...]
> +    owner = "allauth";
>      repo = "django-allauth";
>      tag = version;
> -    hash = "sha256-1HmEJ5E4Vp/CoyzUegqQXpzKUuz3dLx2EEv7dk8fq8w=";
> +    hash = "sha256-gusA9TnsgSSnWBPwHsNYeESD9nX5DWh4HqMgcsoJRw0=";
>    };
>  
>    nativeBuildInputs = [ gettext ];

Please update metadata
