From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide/nixos: remove `with lib;` part 5
Date: Tue, 03 Dec 2024 12:41:09 +0000
Message-ID: <335647.rc1867657046@nixpkgs.nixlore.dev>
In-Reply-To: <335647.patch.6f58cc224f09@nixpkgs.nixlore.dev>
References: <335647@nixpkgs.nixlore.dev> <335647.patch.6f58cc224f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335647#discussion_r1867657046
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/doas.nix b/nixos/modules/security/doas.nix
> @@ -50,53 +48,53 @@ in
> [...]
>        '';
> -      example = literalExpression ''
> +      example = lib.literalExpression ''
>          [
> -          # Allow execution of any command by any user in group doas, requiring
> -          # a password and keeping any previously-defined environment variables.
> +          # Allow execution of lib.any command by lib.any user in group doas, requiring
> +          # a password and keeping lib.any previously-defined environment variables.

revert
