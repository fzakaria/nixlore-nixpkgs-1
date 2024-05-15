From: "thenhnn" <thenhnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/formats: add generator for PHP config files
Date: Wed, 15 May 2024 06:19:13 +0000
Message-ID: <311299.rc1601005426@nixpkgs.nixlore.dev>
In-Reply-To: <311299.rc1600566477@nixpkgs.nixlore.dev>
References: <311299@nixpkgs.nixlore.dev> <311299.rc1600566477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311299#discussion_r1601005426
X-GitHub-Login: thenhnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/settings-options.section.md b/nixos/doc/manual/development/settings-options.section.md
> @@ -146,6 +146,27 @@ have a predefined type and string generator already declared under
> [...]
> +    The `lib` attribute contains functions to be used in settings, for
> +    generating special PHP values:
> +
> +    `mkRaw phpCode`
> +
> +    :   Outputs the given string as raw PHP code
> +
> +    `mkMixedArray list set`

They're used in [SimpleSAMLphp](https://simplesamlphp.org/docs/stable/simplesamlphp-sp.html).
Basically main point of this PR is to supported mixed lists :)
