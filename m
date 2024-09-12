From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: 3.11.43 -> 3.11.45
Date: Thu, 12 Sep 2024 01:40:30 +0000
Message-ID: <341123.rc1755964254@nixpkgs.nixlore.dev>
In-Reply-To: <341123.patch.86df4f6a364b@nixpkgs.nixlore.dev>
References: <341123@nixpkgs.nixlore.dev> <341123.patch.86df4f6a364b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341123#discussion_r1755964254
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flexget/package.nix b/pkgs/by-name/fl/flexget/package.nix
> @@ -5,15 +5,15 @@
> [...]
>      owner = "Flexget";
>      repo = "Flexget";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-KX7Bvu4rt+Q7x2XkBiZMngAgqRKYu90EVi2oQ21o5AI=";
> +    hash = "sha256-QtxtkXKBYf46cS+TAxJGQNQktHpLgGDIf7Czfznzr1s=";
>    };
>  
>    postPatch = ''

Can this be replaced with `pythonRelaxDeps = true`?
