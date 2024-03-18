From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] opshin: init at 0.20.0
Date: Mon, 18 Mar 2024 21:40:57 +0000
Message-ID: <291245.rc1529320594@nixpkgs.nixlore.dev>
In-Reply-To: <291245.rc1529233507@nixpkgs.nixlore.dev>
References: <291245@nixpkgs.nixlore.dev> <291245.rc1529233507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291245#discussion_r1529320594
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/graphlib-backport/default.nix b/pkgs/development/python-modules/graphlib-backport/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  version = "1.0.3";
> +
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "mariushelf";
> +    repo = "graphlib_backport";
> +    rev = "113473ecf2b5b296cadcd1d2439908dca8affc01"; # No tags in repo

Updated!
