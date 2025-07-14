From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/postsrd: settings option, hardening, postfix integration
Date: Mon, 14 Jul 2025 13:55:26 +0000
Message-ID: <424954.rc2205012723@nixpkgs.nixlore.dev>
In-Reply-To: <424954.patch.c915f104b0c8@nixpkgs.nixlore.dev>
References: <424954@nixpkgs.nixlore.dev> <424954.patch.c915f104b0c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424954#discussion_r2205012723
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -62,24 +87,117 @@ in
> [...]
> +            };
> +          };
> +        };
> +        default = { };
> +        description = ''
> +          Configuration options for the postsrsd.conf file.
> +
> +          See the [example configuration](https://github.com/roehling/postsrsd/blob/main/doc/postsrsd.conf) for possible values.

```suggestion
          See the [example configuration](https://github.com/roehling/postsrsd/blob/${cfg.package.version}/doc/postsrsd.conf) for possible values.
```
