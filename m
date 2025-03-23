From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: init module
Date: Sun, 23 Mar 2025 15:49:44 +0000
Message-ID: <392018.rc2009150536@nixpkgs.nixlore.dev>
In-Reply-To: <392018.patch.cadf4cfc8307@nixpkgs.nixlore.dev>
References: <392018@nixpkgs.nixlore.dev> <392018.patch.cadf4cfc8307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392018#discussion_r2009150536
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
> @@ -0,0 +1,329 @@
> [...]
> +
> +        botPolicy = lib.mkOption {
> +          default = null;
> +          description = ''
> +            Anubis policy configuration in Nix syntax. Set to `null` to use the baked-in policy which should be
> +            sufficient for most use-cases.
> +
> +            Has no effect if `settings.POLICY_FNAME` is set to a different value, useful for importing an existing

```suggestion
            This option has no effect if `settings.POLICY_FNAME` is set to a different value, which is useful for importing an existing
```
