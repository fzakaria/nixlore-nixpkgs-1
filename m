From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] python313Packages.atopile: 0.2.69 -> 0.11.2
Date: Sun, 08 Jun 2025 11:08:04 +0000
Message-ID: <393261.rc2134629711@nixpkgs.nixlore.dev>
In-Reply-To: <393261.rc2117173205@nixpkgs.nixlore.dev>
References: <393261@nixpkgs.nixlore.dev> <393261.rc2117173205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393261#discussion_r2134629711
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atopile/default.nix b/pkgs/development/python-modules/atopile/default.nix
> @@ -2,59 +2,67 @@
> [...]
> -  attrs,
> +  atopile-easyeda2ato,
> +  black,
>    case-converter,
> -  cattrs,
> -  click,
> -  deepdiff,
> -  easyeda2ato,

But `easyeda2ato` is still left in the nixpkgs tree and is essentially a duplicate of atopile-easyeda2kicad. The [pypi page](https://pypi.org/project/easyeda2ato/) even points to the same repo as atopile-easyeda2kicad
