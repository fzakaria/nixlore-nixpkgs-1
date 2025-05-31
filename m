From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] python313Packages.atopile: 0.2.69 -> 0.11.2
Date: Sat, 31 May 2025 03:48:14 +0000
Message-ID: <393261.rc2117173205@nixpkgs.nixlore.dev>
In-Reply-To: <393261.patch.93364bdfa067@nixpkgs.nixlore.dev>
References: <393261@nixpkgs.nixlore.dev> <393261.patch.93364bdfa067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393261#discussion_r2117173205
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

does nixpkgs need this unused easyeda2ato [that you packaged](https://github.com/NixOS/nixpkgs/commit/bae59b9f7284133b59673c14bb116ec8facdc6b4) _and_ the new atopile-easyeda2ato? Would it make sense to have the latter replace the former? Or perhaps dropping the former?
