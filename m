From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rimsort: init at 1.0.30
Date: Fri, 11 Jul 2025 16:12:45 +0000
Message-ID: <418507.rc2201153845@nixpkgs.nixlore.dev>
In-Reply-To: <418507.patch.ff90ff193ef0@nixpkgs.nixlore.dev>
References: <418507@nixpkgs.nixlore.dev> <418507.patch.ff90ff193ef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418507#discussion_r2201153845
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rimsort/package.nix b/pkgs/by-name/ri/rimsort/package.nix
> @@ -0,0 +1,182 @@
> [...]
> +        steamworkspy
> +        ;
> +    };
> +
> +  dontBuild = true;
> +
> +  nativeCheckInputs = with python3Packages; [
> +    pytest

```suggestion
    pytestCheckHook
```
