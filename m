From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: add `types.pathWith`
Date: Wed, 29 Jan 2025 11:28:08 +0000
Message-ID: <373287.rc1933709576@nixpkgs.nixlore.dev>
In-Reply-To: <373287.r2580746425@nixpkgs.nixlore.dev>
References: <373287@nixpkgs.nixlore.dev> <373287.r2580746425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373287#discussion_r1933709576
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -60,7 +60,7 @@ in
>          '';
>        };
>        intermediatePasswordFile = lib.mkOption {
> -        type = lib.types.path;
> +        type = lib.types.pathNotInStore;

i think this could be a separate PR, to keep the [one pr for a change guideline](https://github.com/NixOS/nixpkgs/tree/master/lib#make-one-pr-for-each-change) of lib.
And such that we can focus on the introduction of ´pathWith´ solely
