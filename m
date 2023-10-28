From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/incus: init module and tests
Date: Sat, 28 Oct 2023 14:53:22 +0000
Message-ID: <262347.rc1375266614@nixpkgs.nixlore.dev>
In-Reply-To: <262347.patch.3132ba6cdaf6@nixpkgs.nixlore.dev>
References: <262347@nixpkgs.nixlore.dev> <262347.patch.3132ba6cdaf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262347#discussion_r1375266614
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
> @@ -0,0 +1,235 @@
> [...]
> +
> +      startTimeout = lib.mkOption {
> +        type = lib.types.ints.unsigned;
> +        default = 600;
> +        apply = toString;
> +        description = lib.mdDoc ''
> +          Time to wait (in seconds) for incusd to become ready to process requests.
> +          If incusd does not reply within the configured time, incus.service will be

nit:

```suggestion
          If incusd does not reply within the configured time, `incus.service` will be
```
