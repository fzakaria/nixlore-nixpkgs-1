From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pid-fan-controller: init at 0.1.1, nixos/pid-fan-controller: init
Date: Mon, 23 Sep 2024 12:17:57 +0000
Message-ID: <336849.rc1771296262@nixpkgs.nixlore.dev>
In-Reply-To: <336849.rc1771288870@nixpkgs.nixlore.dev>
References: <336849@nixpkgs.nixlore.dev> <336849.rc1771288870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336849#discussion_r1771296262
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pid-fan-controller.nix b/nixos/modules/services/hardware/pid-fan-controller.nix
> @@ -0,0 +1,192 @@
> [...]
> +in
> +{
> +  options.services.pid-fan-controller = {
> +    # the last newline would be replaced by a space followed by the period
> +    # therefore this slightly weired placement of the closing ''
> +    enable = lib.mkEnableOption ''
> +      the PID fan controller, which controls the configured fans by running
> +      a closed-loop PID control loop'';

Thanks. For some reason i head the believe that `"`  was single-line only.
