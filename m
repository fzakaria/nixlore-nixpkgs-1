From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glitchtip: 5.0.5 -> 5.0.9
Date: Thu, 17 Jul 2025 22:56:48 +0000
Message-ID: <425514.rc2214453037@nixpkgs.nixlore.dev>
In-Reply-To: <425514.patch.ad5e9b26e403@nixpkgs.nixlore.dev>
References: <425514@nixpkgs.nixlore.dev> <425514.patch.ad5e9b26e403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425514#discussion_r2214453037
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glitchtip/package.nix b/pkgs/by-name/gl/glitchtip/package.nix
> @@ -61,6 +60,7 @@ let
>        orjson
>        psycopg
>        pydantic
> +      pyyaml

```suggestion
      # undocumented on django-allauth side
      # https://codeberg.org/allauth/django-allauth/issues/4493
      pyyaml
```
