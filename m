From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] devtoolbox: init at 1.2 (and dependencies)
Date: Sat, 02 Nov 2024 13:27:56 +0000
Message-ID: <353033.rc1826569238@nixpkgs.nixlore.dev>
In-Reply-To: <353033.patch.2d1b8b66767f@nixpkgs.nixlore.dev>
References: <353033@nixpkgs.nixlore.dev> <353033.patch.2d1b8b66767f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353033#discussion_r1826569238
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textstat/default.nix b/pkgs/development/python-modules/textstat/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    python3Packages.pytestCheckHook
> +  ];
> +
> +  propagatedBuildInputs = [
> +    setuptools
> +    pyphen
> +  ];
> +

```suggestion
  nativeCheckInputs = [
    pytestCheckHook
    pytest
  ];
```
