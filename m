From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/livekit: init, nixos/lk-jwt-service: init
Date: Fri, 18 Apr 2025 01:16:51 +0000
Message-ID: <399627.rc2049811481@nixpkgs.nixlore.dev>
In-Reply-To: <399627.rc2049795941@nixpkgs.nixlore.dev>
References: <399627@nixpkgs.nixlore.dev> <399627.rc2049795941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399627#discussion_r2049811481
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
> @@ -0,0 +1,86 @@
> [...]
> +          "~@privileged"
> +          "~@resources"
> +        ];
> +        CapabilityBoundingSet = [
> +          "CAP_NET_BIND_SERVICE"
> +          "CAP_NET_RAW"
> +        ];
> +        ExecStart = "${cfg.package}/bin/lk-jwt-service";

Fixed.
