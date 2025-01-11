From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pwlf: 2.3.0 -> 2.4.0
Date: Sat, 11 Jan 2025 15:52:55 +0000
Message-ID: <372964.rc1912071048@nixpkgs.nixlore.dev>
In-Reply-To: <372964.patch.302c5392f503@nixpkgs.nixlore.dev>
References: <372964@nixpkgs.nixlore.dev> <372964.patch.302c5392f503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372964#discussion_r1912071048
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwlf/default.nix b/pkgs/development/python-modules/pwlf/default.nix
> @@ -12,14 +12,14 @@
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "cjekel";
>      repo = "piecewise_linear_fit_py";
> -    tag = "v${version}";
> -    hash = "sha256-FAH38mSaABdNR8lpxxA/YVo5ec2WYOMEsAQqravbM9k=";
> +    tag = "v.${version}";

For reference:

https://github.com/cjekel/piecewise_linear_fit_py/issues/121
