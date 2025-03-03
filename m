From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: support `lib.extendMkDerivation`
Date: Mon, 03 Mar 2025 20:47:23 +0000
Message-ID: <385830.rc1978172464@nixpkgs.nixlore.dev>
In-Reply-To: <385830.rc1976984756@nixpkgs.nixlore.dev>
References: <385830@nixpkgs.nixlore.dev> <385830.rc1976984756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385830#discussion_r1978172464
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/builders/v2/build-composer-project.nix b/pkgs/build-support/php/builders/v2/build-composer-project.nix
> @@ -3,100 +3,114 @@
> [...]
> +            composerStrictValidation
> +            vendorHash
> +            ;
>            inherit (finalAttrs)
>              patches
>              pname
>              src
> -            vendorHash

Yes it's done in the PR linked in this PR
