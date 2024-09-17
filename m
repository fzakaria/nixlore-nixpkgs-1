From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inputmodule: init inputmodule-control (pkg), init inputmodule (module)
Date: Tue, 17 Sep 2024 04:30:00 +0000
Message-ID: <307293.rc1762270360@nixpkgs.nixlore.dev>
In-Reply-To: <307293.patch.6cc454478df7@nixpkgs.nixlore.dev>
References: <307293@nixpkgs.nixlore.dev> <307293.patch.6cc454478df7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307293#discussion_r1762270360
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/inputmodule.nix b/nixos/modules/hardware/inputmodule.nix
> @@ -0,0 +1,18 @@
> [...]
> +  ...
> +}:
> +
> +with lib;
> +{
> +  options.hardware.inputmodule.enable = mkEnableOption ''
> +    Enable support for Framework input modules
> +  '';

```suggestion
  options.hardware.inputmodule.enable = mkEnableOption "support for Framework input modules";
```
