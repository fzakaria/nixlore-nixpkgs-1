From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: add `types.pathWith`
Date: Fri, 14 Feb 2025 05:11:21 +0000
Message-ID: <373287.rc1955566733@nixpkgs.nixlore.dev>
In-Reply-To: <373287.rc1933709576@nixpkgs.nixlore.dev>
References: <373287@nixpkgs.nixlore.dev> <373287.rc1933709576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373287#discussion_r1955566733
X-GitHub-Login: jfly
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

Done!
