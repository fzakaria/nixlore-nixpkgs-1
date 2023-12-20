From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] TLS Support for Bacula
Date: Wed, 20 Dec 2023 01:34:28 +0000
Message-ID: <272865.rc1432091966@nixpkgs.nixlore.dev>
In-Reply-To: <272865.patch.e6eb5882fdda@nixpkgs.nixlore.dev>
References: <272865@nixpkgs.nixlore.dev> <272865.patch.e6eb5882fdda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272865#discussion_r1432091966
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bacula.nix b/nixos/modules/services/backup/bacula.nix
> @@ -108,13 +128,95 @@ let
> [...]
> +        type = types.nullOr types.bool;
> +        default = null;
> +        description = mdDoc ''
> +          Require TLS or TLS-PSK encryption. This directive is ignored unless
> +          one of TLS Enable or TLS PSK Enable is set to true.
> +          If TLS is not required while TLS or TLS-PSK are enabled, then the
> +          Bacula component will connect with other components either with or
> +          without TLS or TLS-PSK

```suggestion
          without TLS or TLS-PSK.
```
