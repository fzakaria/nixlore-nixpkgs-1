From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xonsh: refactor
Date: Fri, 10 May 2024 02:57:47 +0000
Message-ID: <305316.rc1596195230@nixpkgs.nixlore.dev>
In-Reply-To: <305316.rc1595127056@nixpkgs.nixlore.dev>
References: <305316@nixpkgs.nixlore.dev> <305316.rc1595127056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305316#discussion_r1596195230
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonsh/package.nix b/pkgs/by-name/xo/xonsh/package.nix
> @@ -1,23 +1,122 @@
> [...]
> +    src = fetchPypi {
> +      pname = "prompt_toolkit";
> +      version = "3.0.40";
> +      hash = "sha256-o3HAa7HWbNSZ/s1wjlDAtq4ArLqYIrozxYbi8W0bc54=";
> +    };
> +  });
> +
> +  argset = {

No, it does not. I am just avoiding `rec` at all costs (as explained in the commit messages).

https://nix.dev/guides/best-practices.html#recursive-attribute-set-rec
