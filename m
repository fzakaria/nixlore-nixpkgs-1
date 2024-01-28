From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/transfer-sh: init
Date: Sun, 28 Jan 2024 14:41:05 +0000
Message-ID: <283660.rc1468876827@nixpkgs.nixlore.dev>
In-Reply-To: <283660.patch.01e674ba9038@nixpkgs.nixlore.dev>
References: <283660@nixpkgs.nixlore.dev> <283660.patch.01e674ba9038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283660#discussion_r1468876827
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/transfer-sh.nix b/nixos/modules/services/misc/transfer-sh.nix
> @@ -0,0 +1,99 @@
> [...]
> +      description = mdDoc ''
> +        Path to file containing environment variables.
> +        Useful for passing down secrets.
> +        Some variables that can be considered secrets are:
> +         - AWS_ACCESS_KEY
> +         - AWS_ACCESS_KEY
> +         - TLS_PRIVATE_KEY
> +         - HTTP_AUTH_HTPASSWD

```suggestion
         - HTTP_AUTH_HTPASSWD
         - GA_KEY
         - HTTP_AUTH_PASS
         - USERVOICE_KEY
         - AWS_SECRET_KEY
         - STORJ_ACCESS

```
