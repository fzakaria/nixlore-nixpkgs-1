From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide/nixos: remove `with lib;` part 5
Date: Tue, 03 Dec 2024 12:41:00 +0000
Message-ID: <335647.rc1867656847@nixpkgs.nixlore.dev>
In-Reply-To: <335647.patch.6f58cc224f09@nixpkgs.nixlore.dev>
References: <335647@nixpkgs.nixlore.dev> <335647.patch.6f58cc224f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335647#discussion_r1867656847
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/doas.nix b/nixos/modules/security/doas.nix
> @@ -50,53 +48,53 @@ in
> [...]
> +    extraRules = lib.mkOption {
>        default = [];
>        description = ''
>          Define specific rules to be set in the
>          {file}`/etc/doas.conf` file. More specific rules should
>          come after more general ones in order to yield the expected behavior.
> -        You can use `mkBefore` and/or `mkAfter` to ensure
> +        You can use `lib.mkBefore` and/or `mkAfter` to ensure

revert
