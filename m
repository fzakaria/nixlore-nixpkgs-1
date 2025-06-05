From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/draupnir: init, nixosTests.draupnir: init
Date: Thu, 05 Jun 2025 16:57:24 +0000
Message-ID: <400194.rc2129337562@nixpkgs.nixlore.dev>
In-Reply-To: <400194.patch.4b153aad5d36@nixpkgs.nixlore.dev>
References: <400194@nixpkgs.nixlore.dev> <400194.patch.4b153aad5d36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400194#discussion_r2129337562
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,210 @@
> [...]
> +      default = null;
> +      description = ''
> +        File containing the password for Draupnir's Matrix account when used in
> +        conjunction with Pantalaimon to be used in place of
> +        {option}`services.draupnir.settings.pantalaimon.password`.
> +
> +        ::: {.warning}
> +        Read upstream's note on Pantalaimon and E2EE support (or lack thereof) in general:

```suggestion
        Take note that upstream has limited Pantalaimon and E2EE support:
```
