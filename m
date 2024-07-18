From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.captcha: 0.5.0 -> 0.6.0
Date: Thu, 18 Jul 2024 19:29:55 +0000
Message-ID: <328198.rc1683375507@nixpkgs.nixlore.dev>
In-Reply-To: <328198.patch.6565ff4c1572@nixpkgs.nixlore.dev>
References: <328198@nixpkgs.nixlore.dev> <328198.patch.6565ff4c1572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328198#discussion_r1683375507
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/captcha/default.nix b/pkgs/development/python-modules/captcha/default.nix
> @@ -18,8 +18,8 @@ buildPythonPackage rec {
> [...]
>      repo = pname;
> -    rev = "v${version}";
> -    hash = "sha256-TPPuf0BRZPSHPSF0HuGxhjhoSyZQ7r86kSjkrztgZ5w=";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-5d5gts+BXS5OKVziR9cLczsD2QMXZ/n31sPEq+gPlxk=";
>    };
>  
>    propagatedBuildInputs = [ pillow ];

```suggestion
  dependencies = [ pillow ];
```
