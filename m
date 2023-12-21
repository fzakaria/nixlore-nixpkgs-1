From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dovecot: add support for sieve extensions, in particular imapsieve and pipe
Date: Thu, 21 Dec 2023 11:25:01 +0000
Message-ID: <275031.rc1433943540@nixpkgs.nixlore.dev>
In-Reply-To: <275031.rc1433928345@nixpkgs.nixlore.dev>
References: <275031@nixpkgs.nixlore.dev> <275031.rc1433928345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275031#discussion_r1433943540
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -343,6 +376,104 @@ in
> [...]
> +            example = "Junk";
> +            type = types.str;
> +          };
> +
> +          from = mkOption {
> +            default = null;
> +            description = ''
> +              Only execute the administrator Sieve scripts for the mailbox configured with services.dovecot2.imapsieve.mailbox.${name}.name when the message originates from the indicated mailbox.

How do you build the manual? I wanted to check how it looks in there when I wrote this but couldn't figure out a way to do it :D

What would you write instead?
