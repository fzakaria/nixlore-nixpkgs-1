From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Sun, 12 May 2024 14:46:40 +0000
Message-ID: <305538.rc1597651792@nixpkgs.nixlore.dev>
In-Reply-To: <305538.rc1597569248@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.rc1597569248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1597651792
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/cyrus-imap.nix b/nixos/modules/services/mail/cyrus-imap.nix
> @@ -0,0 +1,366 @@
> [...]
> +              The pathname of the IMAP configuration directory. This field is required.
> +            '';
> +          };
> +          lmtpsocket = mkOption {
> +            type = path;
> +            default = "/run/cyrus/lmtp";
> +            description = ''
> +              Unix socket that lmtpd listens on, used by deliver(8). This should match the path specified in cyrus.conf(5).

What if user don’t want to use lmtp?
I think it can’t be set forcely.
