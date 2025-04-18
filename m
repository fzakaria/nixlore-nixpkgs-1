From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/livekit: init, nixos/lk-jwt-service: init
Date: Fri, 18 Apr 2025 01:18:57 +0000
Message-ID: <399627.rc2049812345@nixpkgs.nixlore.dev>
In-Reply-To: <399627.rc2049800930@nixpkgs.nixlore.dev>
References: <399627@nixpkgs.nixlore.dev> <399627.rc2049800930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399627#discussion_r2049812345
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/livekit.nix b/nixos/modules/services/networking/livekit.nix
> @@ -0,0 +1,128 @@
> [...]
> +              rtc = {
> +                port_range_start = cfg.rtc.portRangeStart;
> +                port_range_end = cfg.rtc.portRangeEnd;
> +                use_external_ip = cfg.useExternalIP;
> +              };
> +            }
> +          )
> +        }";

An example for the configuration file: https://github.com/livekit/livekit/blob/master/config-sample.yaml
