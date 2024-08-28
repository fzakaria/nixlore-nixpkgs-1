From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.sudo-rs: remove `with lib;`
Date: Wed, 28 Aug 2024 23:30:00 +0000
Message-ID: <338044.rc1735390422@nixpkgs.nixlore.dev>
In-Reply-To: <338044.patch.9dfb6b691d3f@nixpkgs.nixlore.dev>
References: <338044@nixpkgs.nixlore.dev> <338044.patch.9dfb6b691d3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338044#discussion_r1735390422
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/sudo-rs.nix b/nixos/modules/security/sudo-rs.nix
> @@ -76,15 +73,15 @@ in
> [...]
>  
> -    extraRules = mkOption {
> +    extraRules = lib.mkOption {
>        description = ''
>          Define specific rules to be in the {file}`sudoers` file.
>          More specific rules should come after more general ones in order to
> -        yield the expected behavior. You can use mkBefore/mkAfter to ensure
> +        yield the expected behavior. You can use lib.mkBefore/mkAfter to ensure

revert
