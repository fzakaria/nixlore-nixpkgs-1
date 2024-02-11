From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats: pkgs.formats version of lib.generators.toINIWithGlobalSection
Date: Sun, 11 Feb 2024 22:37:40 +0000
Message-ID: <286399.rc1485679003@nixpkgs.nixlore.dev>
In-Reply-To: <286399.patch.8b2d86b982c5@nixpkgs.nixlore.dev>
References: <286399@nixpkgs.nixlore.dev> <286399.patch.8b2d86b982c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286399#discussion_r1485679003
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/settings-options.section.md b/nixos/doc/manual/development/settings-options.section.md
> @@ -60,6 +60,22 @@ have a predefined type and string generator already declared under
> [...]
> +    `listToValue`
> +
> +    :   A function for turning a list of values into a single value.
> +
> +    It returns a set with INI-specific attributes `type` and `generate`
> +    as specified [below](#pkgs-formats-result).
> +
> +`pkgs.formats.iniWithGlobalSection` { *`listsAsDuplicateKeys`* ? false, *`listToValue`* ? null, \.\.\. }

I think this section should have a bit more information, especially the fact that a submodule with separate options for the global and other sections is returned. A warning about it not being compatible with `ini` and how it compares to it would also be great.
