From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postfix: modernize, cleanup
Date: Mon, 23 Jun 2025 03:04:33 +0000
Message-ID: <416840.rc2160636084@nixpkgs.nixlore.dev>
In-Reply-To: <416840.patch.7f52135a59b6@nixpkgs.nixlore.dev>
References: <416840@nixpkgs.nixlore.dev> <416840.patch.7f52135a59b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416840#discussion_r2160636084
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -584,6 +516,163 @@ in
> [...]
> +              defaultText = lib.literalExpression ''
> +                config.security.pki.caBundle
> +              '';
> +              example = lib.literalExpression ''
> +                ''${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt
> +              '';
> +              description = ''
> +                file containing CA certificates of root CAs trusted to sign either remote SMTP server certificates or intermediate CA certificates.

```suggestion
                File containing CA certificates of root CAs trusted to sign either remote SMTP server certificates or intermediate CA certificates.
```
