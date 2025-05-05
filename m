From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Update OpenStack clients
Date: Mon, 05 May 2025 14:12:33 +0000
Message-ID: <403165.rc2073531425@nixpkgs.nixlore.dev>
In-Reply-To: <403165.patch.bd798bc09b43@nixpkgs.nixlore.dev>
References: <403165@nixpkgs.nixlore.dev> <403165.patch.bd798bc09b43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403165#discussion_r2073531425
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stestr/default.nix b/pkgs/development/python-modules/stestr/default.nix
> @@ -16,30 +15,22 @@
> [...]
> +    flit-core
>    ];
>  
> -  propagatedBuildInputs = [
> +  dependencies = [
>      cliff
>      fixtures
>      future

```suggestion
```
https://github.com/search?q=repo%3Amtreinish%2Fstestr+future+language%3APython&type=code&l=Python
