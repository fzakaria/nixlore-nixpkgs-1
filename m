From: "M0ustach3" <M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/crowdsec: init
Date: Sun, 09 Mar 2025 17:48:03 +0000
Message-ID: <387625.rc1986379766@nixpkgs.nixlore.dev>
In-Reply-To: <387625.rc1986125023@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev> <387625.rc1986125023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625#discussion_r1986379766
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,867 @@
> [...]
> +        else
> +          (
> +            if cfg.settings.console.token != null then
> +              pkgs.writeText "console_token.txt" cfg.settings.console.token
> +            else
> +              null
> +          );
> +      simulationFile = format.generate "simulation.yaml" cfg.settings.simulation;

You're totally right. This has been removed
