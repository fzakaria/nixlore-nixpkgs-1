From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add `types.attrTag`
Date: Sun, 04 Feb 2024 16:33:53 +0000
Message-ID: <284551.rc1477365728@nixpkgs.nixlore.dev>
In-Reply-To: <284551.rc1475420098@nixpkgs.nixlore.dev>
References: <284551@nixpkgs.nixlore.dev> <284551.rc1475420098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284551#discussion_r1477365728
X-GitHub-Login: roberth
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

Got a bit lengthy, but worth it.
