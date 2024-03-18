From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] opshin: init at 0.20.0
Date: Mon, 18 Mar 2024 20:29:36 +0000
Message-ID: <291245.rc1529233507@nixpkgs.nixlore.dev>
In-Reply-To: <291245.patch.5e1d995fdc13@nixpkgs.nixlore.dev>
References: <291245@nixpkgs.nixlore.dev> <291245.patch.5e1d995fdc13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291245#discussion_r1529233507
X-GitHub-Login: nim65s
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

a tag is available for v1.1.0: https://github.com/mariushelf/graphlib_backport/releases/tag/1.1.0
