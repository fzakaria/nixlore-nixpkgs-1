From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postfix: modernize, cleanup
Date: Tue, 17 Jun 2025 11:40:31 +0000
Message-ID: <416840.rc2152048315@nixpkgs.nixlore.dev>
In-Reply-To: <416840.patch.7f52135a59b6@nixpkgs.nixlore.dev>
References: <416840@nixpkgs.nixlore.dev> <416840.patch.7f52135a59b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416840#discussion_r2152048315
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -355,23 +355,43 @@ in
> [...]
> +          This service listens for plain text SMTP connections on port 587
> +          and supports explicit TLS via StartTLS.
> +
> +          It is a way for clients to login and submit mails after an inband
> +          connection upgrade using StartTLS.
> +
> +          [RFC8314](https://www.rfc-editor.org/rfc/rfc8314) discourages the use
> +          of implicit TLS for mail submissionn.

Do you mean explicit here? Also "submission*n*", and usually there's a space after "RFC".
