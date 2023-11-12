From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hwdata: init at 2.4.1
Date: Sun, 12 Nov 2023 15:36:02 +0000
Message-ID: <266684.rc1390433947@nixpkgs.nixlore.dev>
In-Reply-To: <266684.r1726281240@nixpkgs.nixlore.dev>
References: <266684@nixpkgs.nixlore.dev> <266684.r1726281240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266684#discussion_r1390433947
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-hwdata/default.nix b/pkgs/development/python-modules/python-hwdata/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = "python-hwdata";
> +    rev = "python-hwdata-${version}-1";
> +    hash = "sha256-hmvxVF9LOkezXnJdbtbEJWhU4uvUJgxQHYeWUoiniF0=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools ];
> +
> +  # Default hwdata database locations are hardcoded to /usr/share/hwdata

```suggestion
```

We encounter hardcoded/FHS paths all the time, it is not note-worthy and the substitution already says as much.
