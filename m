From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/davfs2: Convert extraConfig to freeform type (RFC42)
Date: Tue, 19 Mar 2024 11:06:02 +0000
Message-ID: <297014.rc1530154601@nixpkgs.nixlore.dev>
In-Reply-To: <297014.patch.8616aca59a9c@nixpkgs.nixlore.dev>
References: <297014@nixpkgs.nixlore.dev> <297014.patch.8616aca59a9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297014#discussion_r1530154601
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/davfs2.nix b/nixos/modules/services/network-filesystems/davfs2.nix
> @@ -39,23 +41,30 @@ in
> [...]
> +      example = literalExpression '' {
> +        kernel_fs = "coda";
> +        proxy = "foo.bar:8080";
> +        use_locks = 0;
> +      } '';
>        description = lib.mdDoc ''
> -        Extra lines appended to the configuration of davfs2.
> +        Extra settings appended to the configuration of davfs2.

Have we some upstream doc we can link?
