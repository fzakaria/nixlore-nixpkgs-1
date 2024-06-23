From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.albucore: init at 0.0.11
Date: Sun, 23 Jun 2024 02:21:52 +0000
Message-ID: <321370.rc1649844188@nixpkgs.nixlore.dev>
In-Reply-To: <321370.patch.eec46c96b941@nixpkgs.nixlore.dev>
References: <321370@nixpkgs.nixlore.dev> <321370.patch.eec46c96b941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321370#discussion_r1649844188
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/albucore/default.nix b/pkgs/development/python-modules/albucore/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    pythonRelaxDepsHook
> +  ];
> +
> +  dependencies = [
> +    numpy
> +    opencv4
> +    tomli
> +    typing-extensions

```suggestion
```
https://github.com/albumentations-team/albucore/blob/94682983f4fc66c438f323434c3c0a240638bcd3/setup.py#L8-L20
