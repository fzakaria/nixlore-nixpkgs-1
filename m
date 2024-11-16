From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Sat, 16 Nov 2024 00:36:56 +0000
Message-ID: <355785.rc1844729934@nixpkgs.nixlore.dev>
In-Reply-To: <355785.patch.cc671e2b6baa@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.patch.cc671e2b6baa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1844729934
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/porn-vault/default.nix b/nixos/modules/services/web-apps/porn-vault/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +        type = lib.types.bool;
> +        default = false;
> +        description = ''
> +          Whether to open the Porn-Vault port in the firewall.
> +        '';
> +      };
> +
> +      config = {

```suggestion
      settings = {
```

We also usually call this kind of option "settings", but it's up to you really :p
