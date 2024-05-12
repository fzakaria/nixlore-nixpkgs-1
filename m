From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Sun, 12 May 2024 01:39:46 +0000
Message-ID: <305538.rc1597533098@nixpkgs.nixlore.dev>
In-Reply-To: <305538.patch.8d90446d39db@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.patch.8d90446d39db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1597533098
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/cyrus-imap.nix b/nixos/modules/services/mail/cyrus-imap.nix
> @@ -0,0 +1,607 @@
> [...]
> +          '';
> +          example = 0;
> +        };
> +        period = mkOption {
> +          type = nullOr int;
> +          default = null;
> +          description = ''
> +            The interval (in minutes) at which to run the command. This integer value is optional, but SHOULD be a positive integer > 10.

> The interval (in minutes) at which to run the command.

Run what command? And for what purpose?
