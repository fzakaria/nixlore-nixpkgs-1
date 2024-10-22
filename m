From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] netbox: 3.7.8 -> 4.1.3
Date: Tue, 22 Oct 2024 23:24:15 +0000
Message-ID: <331750.rc1811557541@nixpkgs.nixlore.dev>
In-Reply-To: <331750.patch.bfcf52beea44@nixpkgs.nixlore.dev>
References: <331750@nixpkgs.nixlore.dev> <331750.patch.bfcf52beea44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331750#discussion_r1811557541
X-GitHub-Login: SuperSandro2000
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

```suggestion
    owner = "django-mptt";
    repo = "django-mptt";
```
