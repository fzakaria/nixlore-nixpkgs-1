From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postfix: replace tls cert/key options and allow removing settings from rendered main.cf
Date: Wed, 11 Jun 2025 16:36:41 +0000
Message-ID: <413427.rc2140636093@nixpkgs.nixlore.dev>
In-Reply-To: <413427.patch.3cb8d47c1ae9@nixpkgs.nixlore.dev>
References: <413427@nixpkgs.nixlore.dev> <413427.patch.3cb8d47c1ae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413427#discussion_r2140636093
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -564,16 +572,60 @@ in
> [...]
> +            };
> +          };
> +        };
> +
>          description = ''
>            The main.cf configuration file as key value set.
> +
> +          Values that are null or an empty list will not be rendered.

```suggestion
          Null values will not be rendered.
```
