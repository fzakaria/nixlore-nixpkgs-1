From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etebase-server: 0.11.0 -> 0.13.1
Date: Tue, 04 Jun 2024 09:54:39 +0000
Message-ID: <316984.rc1625713220@nixpkgs.nixlore.dev>
In-Reply-To: <316984.patch.3d3f02967bd7@nixpkgs.nixlore.dev>
References: <316984@nixpkgs.nixlore.dev> <316984.patch.3d3f02967bd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316984#discussion_r1625713220
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etebase/default.nix b/pkgs/servers/etebase/default.nix
> @@ -16,22 +16,27 @@ let
> [...]
>    patches = [ ./secret.patch ];
> 
>    doCheck = false;
> 
>    propagatedBuildInputs = with python.pkgs; [
>      aiofiles
> -    django_3
> +    django

```suggestion
    django_4
```
