From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafana-alloy: add NixOS module
Date: Mon, 10 Jun 2024 10:17:16 +0000
Message-ID: <318306.rc1633007582@nixpkgs.nixlore.dev>
In-Reply-To: <318306.rc1632918663@nixpkgs.nixlore.dev>
References: <318306@nixpkgs.nixlore.dev> <318306.rc1632918663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318306#discussion_r1633007582
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana-alloy.nix b/nixos/modules/services/monitoring/grafana-alloy.nix
> @@ -0,0 +1,80 @@
> [...]
> +        functioning in the last valid state.
> +      '';
> +    };
> +
> +    extraFlags = mkOption {
> +      type = with lib.types; listOf str;
> +      default = [ ];
> +      example = [ "--server.http.listen-addr=127.0.0.1:12346" "-disable-reporting" ];

Done
