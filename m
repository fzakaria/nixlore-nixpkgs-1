From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nezha: init
Date: Mon, 28 Jul 2025 17:32:49 +0000
Message-ID: <364156.rc2237390736@nixpkgs.nixlore.dev>
In-Reply-To: <364156.patch.b5916099b2d6@nixpkgs.nixlore.dev>
References: <364156@nixpkgs.nixlore.dev> <364156.patch.b5916099b2d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364156#discussion_r2237390736
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/nezha.nix b/nixos/modules/services/monitoring/nezha.nix
> @@ -0,0 +1,183 @@
> [...]
> +      mutableConfig = lib.mkOption {
> +        type = lib.types.bool;
> +        default = true;
> +        description = ''
> +          Whether the config.yaml is writeable by Nezha.
> +
> +          If this option is disabled, changes on the web interface won't
> +          be possible. If an config.yaml is present, it will be overwritten.

```suggestion
          Whether the {file}`config.yaml` is writeable by Nezha.

          If this option is disabled, changes on the web interface won't
          be possible. If a {file}`config.yaml` is present, it will be overwritten.
```
