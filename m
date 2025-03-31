From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Mon, 31 Mar 2025 11:10:44 +0000
Message-ID: <370444.rc2020852553@nixpkgs.nixlore.dev>
In-Reply-To: <370444.rc2020821306@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.rc2020821306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r2020852553
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/vars/options.nix b/nixos/modules/system/vars/options.nix
> @@ -0,0 +1,185 @@
> [...]
> +
> +          Takes the file as an argument and returns maybe an attrset which should at least contain the `path` attribute.
> +          Can be used to set other file attributes as well, like `value`.
> +        '';
> +        default = { };
> +      };
> +    };
> +    generators = lib.mkOption {

It seems that you have an insofar unnamed domain entity for groups of files that are generated together, and perhaps its name should be put here.
