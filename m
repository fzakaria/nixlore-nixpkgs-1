From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fanctrl: init at 1.0.3; add nixos module
Date: Fri, 27 Jun 2025 13:42:37 +0000
Message-ID: <388514.rc2172078245@nixpkgs.nixlore.dev>
In-Reply-To: <388514.patch.cfe95170f104@nixpkgs.nixlore.dev>
References: <388514@nixpkgs.nixlore.dev> <388514.patch.cfe95170f104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388514#discussion_r2172078245
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/fw-fanctrl.nix b/nixos/modules/hardware/fw-fanctrl.nix
> @@ -0,0 +1,132 @@
> [...]
> +        Type = "simple";
> +        Restart = "always";
> +        ExecStart =
> +          let
> +            configFile =
> +              if cfg.config.strategies == null then
> +                "${pkgs.fw-fanctrl}/share/fw-fanctrl/config.json"
> +              else

```suggestion
```

shouldn't be needed anymore
