From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fahrplan: init at 1.1.2
Date: Sun, 20 Oct 2024 04:50:44 +0000
Message-ID: <349904.rc1807640361@nixpkgs.nixlore.dev>
In-Reply-To: <349904.patch.8a82b78f5872@nixpkgs.nixlore.dev>
References: <349904@nixpkgs.nixlore.dev> <349904.patch.8a82b78f5872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349904#discussion_r1807640361
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fahrplan/package.nix b/pkgs/by-name/fa/fahrplan/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  build-system = with python3.pkgs; [
> +    setuptools
> +  ];
> +
> +  dependencies = with python3.pkgs; [
> +    dateutil

```suggestion
    python-dateutil
```
`dateutil` is an alias
