From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add `types.attrTag`
Date: Fri, 02 Feb 2024 01:54:16 +0000
Message-ID: <284551.rc1475420098@nixpkgs.nixlore.dev>
In-Reply-To: <284551.patch.f35468653682@nixpkgs.nixlore.dev>
References: <284551@nixpkgs.nixlore.dev> <284551.patch.f35468653682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284551#discussion_r1475420098
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -279,6 +282,67 @@ Submodules are detailed in [Submodule](#section-option-types-submodule).
> [...]
> +    type.
> +
> +    This type appears in the documentation as _attribute-tagged union_.
> +
> +    Example:
> +
> +    ```nix
> +    types.attrTag {

Would be good to have a full (self-contained module) example including assigning `config` to use the declared option with one of the types.
