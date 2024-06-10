From: "hbjydev" <hbjydev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafana-alloy: add NixOS module
Date: Mon, 10 Jun 2024 09:23:01 +0000
Message-ID: <318306.rc1632925838@nixpkgs.nixlore.dev>
In-Reply-To: <318306.r2107222850@nixpkgs.nixlore.dev>
References: <318306@nixpkgs.nixlore.dev> <318306.r2107222850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318306#discussion_r1632925838
X-GitHub-Login: hbjydev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/grafana-alloy.nix b/nixos/tests/grafana-alloy.nix
> @@ -0,0 +1,32 @@
> [...]
> +    };
> +
> +    inherit nodes;
> +
> +    testScript = ''
> +      start_all()
> +
> +      machine.wait_for_unit("grafana-alloy.service")

```suggestion
      machine.wait_for_unit("alloy.service")
```
