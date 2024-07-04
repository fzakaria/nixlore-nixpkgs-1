From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.nireports: init at 23.2.1
Date: Thu, 04 Jul 2024 02:03:23 +0000
Message-ID: <317618.rc1664983099@nixpkgs.nixlore.dev>
In-Reply-To: <317618.patch.959c312ad07a@nixpkgs.nixlore.dev>
References: <317618@nixpkgs.nixlore.dev> <317618.patch.959c312ad07a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317618#discussion_r1664983099
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nireports/default.nix b/pkgs/development/python-modules/nireports/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +    svgutils
> +    templateflow
> +  ] ++ lib.optionals (pythonOlder "3.12") [
> +    importlib-resources
> +  ];
> +
> +  env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
> +

```suggestion
```
IIRC, this variable should be set automatically now.
