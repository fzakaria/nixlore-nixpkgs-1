From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: init module
Date: Sun, 23 Mar 2025 15:52:41 +0000
Message-ID: <392018.rc2009151053@nixpkgs.nixlore.dev>
In-Reply-To: <392018.patch.cadf4cfc8307@nixpkgs.nixlore.dev>
References: <392018@nixpkgs.nixlore.dev> <392018.patch.cadf4cfc8307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392018#discussion_r2009151053
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
> @@ -0,0 +1,329 @@
> [...]
> +      };
> +      METRICS_BIND = lib.mkOption {
> +        default = "/run/anubis/anubis-${name}-metrics.sock";
> +        description = ''
> +          The address Anubis' metrics server should listen to, see Go's [`net.Listen`](https://pkg.go.dev/net#Listen)
> +          for syntax.
> +
> +          The metrics server is enabled by default and may be disabled. However, ue to implementation details, this is

```suggestion
          The metrics server is enabled by default and may be disabled. However, due to implementation details, this is
```
