From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Correct password option docs and add related tests
Date: Sat, 23 Nov 2024 11:36:17 +0000
Message-ID: <310484.rc1855177446@nixpkgs.nixlore.dev>
In-Reply-To: <310484.rc1841074662@nixpkgs.nixlore.dev>
References: <310484@nixpkgs.nixlore.dev> <310484.rc1841074662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310484#discussion_r1855177446
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -352,7 +357,8 @@ let
>            promptly.
>  
>            Note that the {option}`password` option will override this
> -          option if both are set.
> +          option if both are set. One exception to this rule is if
> +          `systemd.sysusers.enable = true;`.

Only for `mutableUsers = false`; though, see https://github.com/NixOS/nixpkgs/blob/400e3ecf59205c6197e093e571e6518a669c4d55/nixos/modules/config/users-groups.nix#L417-L421
